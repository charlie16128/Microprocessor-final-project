#include <stdio.h>
#include <string.h>
#include "Arcade.h"

#define PLAYER_X 12
#define OBSTACLE_POOL 8U
#define SHIELD_LIMIT 4U
#define SPEED_INTERVAL (10000U / ARCADE_STEP_MS)
#define SHIELD_INTERVAL (20000U / ARCADE_STEP_MS)
#define RESPAWN_STEPS (1000U / ARCADE_STEP_MS)
/* 車速以百分之一 km/h 保存，9999 km/h 為四位顯示與運算保護上限。 */
#define SPEED_CENTI_LIMIT 999900UL
#define SPAWN_AHEAD_MM 55000L
#define MM_PER_PIXEL 500L

typedef enum { CHOOSE, RUNNING, PAUSED, LOST } RaceScreen;

typedef struct {
    uint8_t minGap;
    uint8_t maxGap;
    uint8_t initialSpeed;
    uint8_t accelerationPercent;
    const char *name;
} Difficulty;

typedef struct {
    int32_t aheadMm;
    uint8_t lanes;
    uint8_t barrierLane;
} Traffic;

typedef struct {
    int32_t aheadMm;
    uint8_t lane;
    uint8_t active;
} ShieldPickup;

static const Difficulty difficulties[] = {
    {65U, 90U, 40U, 5U, "easy"},
    {50U, 70U, 50U, 10U, "normal"},
    {40U, 60U, 60U, 15U, "hard"}
};
static const uint8_t laneY[] = {20U, 37U, 54U};
static const uint8_t car[] = {0x38, 0x7C, 0xFE, 0x7F, 0x63, 0x63, 0x63,
                              0x63, 0x63, 0x63, 0x7F, 0xFE, 0x7C, 0x38};
static RaceScreen screen;
static Traffic traffic[OBSTACLE_POOL];
static ShieldPickup pickup;
static uint32_t randomState, distanceMeters, bestScore, speedCenti;
static uint32_t spawnRemainingMm;
static uint16_t meterRemainder, travelRemainder, speedTicks, shieldTicks;
static uint8_t roadPhase, difficulty, lives, shields, lane, invulnerable;

/* 產生下一個偽隨機數，供障礙與護盾車道選擇使用。 */
static uint32_t NextRandom(void)
{
    randomState ^= randomState << 13;
    randomState ^= randomState >> 17;
    randomState ^= randomState << 5;
    return randomState;
}

/* 四顆 LED 顯示護盾數量，七段顯示整數車速，生命由 LCD 顯示。 */
static void ShowIndicators(void)
{
    ArcadeLEDs((uint8_t)((1U << shields) - 1U));
    ArcadeSevenSegment((uint16_t)(speedCenti / 100U), 1);
}

/* 重設三點生命、零護盾與目前難度的起始速度，開始無盡賽車。 */
static void StartRace(void)
{
    memset(traffic, 0, sizeof(traffic));
    memset(&pickup, 0, sizeof(pickup));
    distanceMeters = 0;
    meterRemainder = travelRemainder = 0;
    speedTicks = shieldTicks = 0;
    roadPhase = 0;
    spawnRemainingMm = 4000U;
    speedCenti = (uint32_t)difficulties[difficulty].initialSpeed * 100U;
    lives = 3;
    shields = 0;
    lane = 1;
    invulnerable = 0;
    screen = RUNNING;
    ArcadeBeep(0);
    ShowIndicators();
}

/* 設定隨機種子與預設難度，進入賽車準備畫面。 */
void RacingInit(uint32_t seed)
{
    randomState = seed ? seed : 1U;
    difficulty = 1;
    screen = CHOOSE;
    ArcadeLEDs(0);
}

/* 處理難度、暫停與重玩，護盾由碰撞流程自動使用。 */
uint8_t RacingKey(uint8_t key)
{
    switch (screen) {
    case CHOOSE:
        if (key == 9U) return 0U;
        if (key == 2U && difficulty > 0U) --difficulty;
        if (key == 8U && difficulty < 2U) ++difficulty;
        if (key == 5U) StartRace();
        break;
    case RUNNING:
        if (key == 9U) {
            screen = PAUSED;
            ArcadeBeep(0);
        }
        break;
    case PAUSED:
        if (key == 9U) return 0U;
        if (key == 5U) screen = RUNNING;
        if (key == 1U) StartRace();
        break;
    case LOST:
        if (key == 9U) return 0U;
        if (key == 5U) StartRace();
        break;
    }
    return 1U;
}

/* 生成一批障礙，若同位置有護盾則避開該護盾車道。 */
static void SpawnTraffic(uint32_t stepMm)
{
    const Difficulty *rules = &difficulties[difficulty];
    uint8_t index;
    uint32_t gapMm;

    for (index = 0; index < OBSTACLE_POOL; ++index) {
        Traffic *batch = &traffic[index];
        uint8_t first;
        if (batch->lanes != 0U) continue;
        first = (uint8_t)(NextRandom() % 3U);
        batch->lanes = (uint8_t)(1U << first);
        batch->barrierLane = 3U;
        if (NextRandom() % 3U <= difficulty) {
            uint8_t second = (uint8_t)((first + 1U + NextRandom() % 2U) % 3U);
            batch->lanes |= (uint8_t)(1U << second);
            batch->barrierLane = second;
        }
        if (pickup.active && pickup.aheadMm > SPAWN_AHEAD_MM - 7000L) {
            batch->lanes &= (uint8_t)~(1U << pickup.lane);
        }
        batch->aheadMm = SPAWN_AHEAD_MM;
        break;
    }

    gapMm = 1000U * (rules->minGap + NextRandom() % (rules->maxGap - rules->minGap + 1U));
    /* 高速時至少保留 600 ms 的批次間距。 */
    spawnRemainingMm = gapMm > stepMm * 30U ? gapMm : stepMm * 30U;
}

/* 每二十秒在前方可用車道產生一顆護盾，護盾圖案與障礙不重疊。 */
static void SpawnShield(void)
{
    uint8_t blocked = 0;
    uint8_t index;
    uint8_t choice = (uint8_t)(NextRandom() % 3U);

    for (index = 0; index < OBSTACLE_POOL; ++index) {
        if (traffic[index].aheadMm > SPAWN_AHEAD_MM - 7000L) {
            blocked |= traffic[index].lanes;
        }
    }
    for (index = 0; index < 3U; ++index) {
        uint8_t candidate = (choice + index) % 3U;
        if (!(blocked & (1U << candidate))) {
            pickup.active = 1;
            pickup.lane = candidate;
            pickup.aheadMm = SPAWN_AHEAD_MM;
            return;
        }
    }
}

/* 用本次移動前後的位置檢查穿越玩家車身，避免高速穿透。 */
static uint8_t CrossesPlayer(int32_t before, int32_t after)
{
    return before > -14L * MM_PER_PIXEL && after < 14L * MM_PER_PIXEL;
}

/* 移動護盾並在同車道接觸時自動收集，上限四個。 */
static void UpdateShield(uint32_t stepMm)
{
    int32_t before;
    if (!pickup.active) return;
    before = pickup.aheadMm;
    pickup.aheadMm -= (int32_t)stepMm;
    if (lane == pickup.lane && CrossesPlayer(before, pickup.aheadMm)) {
        if (shields < SHIELD_LIMIT) ++shields;
        pickup.active = 0;
        ArcadeBeep(50);
    } else if (pickup.aheadMm <= -(PLAYER_X + 14L) * MM_PER_PIXEL) {
        pickup.active = 0;
    }
}

/* 移動障礙並檢查碰撞，優先消耗護盾，無護盾才扣生命。 */
static void UpdateTraffic(uint32_t stepMm)
{
    uint8_t index;
    uint8_t laneMask = (uint8_t)(1U << lane);

    for (index = 0; index < OBSTACLE_POOL; ++index) {
        Traffic *batch = &traffic[index];
        int32_t before;
        if (!batch->lanes) continue;
        before = batch->aheadMm;
        batch->aheadMm -= (int32_t)stepMm;
        if (!invulnerable && (batch->lanes & laneMask) &&
            CrossesPlayer(before, batch->aheadMm)) {
            batch->lanes &= (uint8_t)~laneMask;
            if (shields) {
                --shields;
                ArcadeBeep(60);
            } else {
                --lives;
                ArcadeBeep(160);
            }
            invulnerable = RESPAWN_STEPS;
        }
        if (batch->aheadMm <= -(PLAYER_X + 14L) * MM_PER_PIXEL) batch->lanes = 0;
    }
}

/* 每步更新車道、距離、護盾與碰撞，每十秒依難度增加 5%、10% 或 15% 車速。 */
void RacingUpdate(uint16_t adc, uint8_t heldKey)
{
    uint32_t numerator;
    uint32_t stepMm;
    uint32_t meters;
    (void)heldKey;

    if (screen != RUNNING) return;
    lane = adc <= 1365U ? 0U : adc <= 2730U ? 1U : 2U;
    if (++speedTicks == SPEED_INTERVAL) {
        speedTicks = 0;
        speedCenti = (speedCenti * (100U + difficulties[difficulty].accelerationPercent) + 50U) / 100U;
        if (speedCenti > SPEED_CENTI_LIMIT) speedCenti = SPEED_CENTI_LIMIT;
    }
    /* 百分之一 km/h 在一個 20 ms 步進內換算成毫米，保留除法餘數。 */
    numerator = speedCenti * ARCADE_STEP_MS + travelRemainder;
    stepMm = numerator / 360U;
    travelRemainder = (uint16_t)(numerator % 360U);
    meters = (meterRemainder + stepMm) / 1000U;
    meterRemainder = (uint16_t)((meterRemainder + stepMm) % 1000U);
    if (UINT32_MAX - distanceMeters < meters) distanceMeters = UINT32_MAX;
    else distanceMeters += meters;
    roadPhase = (uint8_t)((roadPhase + meters * 2U) % 12U);

    if (invulnerable) --invulnerable;
    UpdateShield(stepMm);
    UpdateTraffic(stepMm);
    if (!lives) {
        screen = LOST;
        if (distanceMeters > bestScore) bestScore = distanceMeters;
        ShowIndicators();
        return;
    }

    if (stepMm >= spawnRemainingMm) SpawnTraffic(stepMm);
    else spawnRemainingMm -= stepMm;
    if (++shieldTicks == SHIELD_INTERVAL) {
        shieldTicks = 0;
        SpawnShield();
    }
    ShowIndicators();
}

/* 在指定位置繪製車輛像素圖，玩家車使用不同車身圖樣。 */
static void DrawCar(int x, uint8_t y, uint8_t player)
{
    uint8_t col, row;
    for (col = 0; col < sizeof(car); ++col) {
        uint8_t pixels = car[col];
        if (player && col >= 2U && col <= 11U) pixels &= 0xE7U;
        if (x + col < 0 || x + col >= 128) continue;
        for (row = 0; row < 8U; ++row) {
            if (pixels & (1U << row)) ArcadePixel((uint8_t)(x + col), y - 4U + row, 1);
        }
    }
}

/* 在指定位置繪製路障，裁切超出畫面左右邊界的部分。 */
static void DrawBarrier(int x, uint8_t y)
{
    uint8_t row, col;
    for (col = 0; col < 14U; ++col) {
        if (x + col < 0 || x + col >= 128) continue;
        for (row = 0; row < 8U; ++row) {
            if (col == 0U || col == 13U || row == 0U || row == 7U ||
                col == 3U + row || col == 10U - row) {
                ArcadePixel((uint8_t)(x + col), y - 4U + row, 1);
            }
        }
    }
}

/* 繪製可收集的空心盾牌圖案，與實心車輛和方形路障區分。 */
static void DrawShield(int x, uint8_t y)
{
    static const uint8_t rows[] = {0x7C,0x44,0x44,0x44,0x44,0x28,0x10};
    uint8_t row, col;
    for (row = 0; row < 7U; ++row) {
        for (col = 0; col < 7U; ++col) {
            if (x + col >= 0 && x + col < 128 && (rows[row] & (1U << col))) {
                ArcadePixel((uint8_t)(x + col), y - 3U + row, 1);
            }
        }
    }
}

/* 繪製道路、生命、護盾數、累積里程與目前賽道物件。 */
static void DrawRace(void)
{
    char hud[22];
    uint8_t x, index;

    sprintf(hud, "H%u S%u %luM", (unsigned int)lives, (unsigned int)shields,
            (unsigned long)distanceMeters);
    ArcadeText(2, 2, hud, 1);
    for (x = 0; x < 128U; ++x) {
        ArcadePixel(x, 12, 1);
        ArcadePixel(x, 61, 1);
        if ((x + roadPhase) % 12U < 6U) {
            ArcadePixel(x, 28, 1);
            ArcadePixel(x, 45, 1);
        }
    }
    for (index = 0; index < OBSTACLE_POOL; ++index) {
        uint8_t obstacleLane;
        int position = PLAYER_X + (int)(traffic[index].aheadMm / MM_PER_PIXEL);
        for (obstacleLane = 0; obstacleLane < 3U; ++obstacleLane) {
            if (!(traffic[index].lanes & (1U << obstacleLane))) continue;
            if (obstacleLane == traffic[index].barrierLane) DrawBarrier(position, laneY[obstacleLane]);
            else DrawCar(position, laneY[obstacleLane], 0);
        }
    }
    if (pickup.active) {
        DrawShield(PLAYER_X + (int)(pickup.aheadMm / MM_PER_PIXEL), laneY[pickup.lane]);
    }
    if ((invulnerable / 5U) % 2U == 0U) DrawCar(PLAYER_X, laneY[lane], 1);
}

/* 依目前狀態繪製準備、遊玩、暫停或生命耗盡後的結算畫面。 */
void RacingRender(void)
{
    ArcadeClear();
    switch (screen) {
    case CHOOSE: {
        char difficultyLine[20];

        ArcadeText(46, 0, "RACING", 1);
        sprintf(difficultyLine, "Difficult : %s", difficulties[difficulty].name);
        ArcadeText(2, 24, difficultyLine, 1);
        ArcadeText(2, 36, "VR1 CHANGE LANE", 1);
        ArcadeText(2, 46, "2/8 DIFFICULTY", 1);
        ArcadeText(2, 56, "5/PB15 START 9 BACK", 1);
        break;
    }
    case RUNNING:
        DrawRace();
        break;
    case PAUSED:
        ArcadeText(28, 8, "RACING PAUSE", 1);
        ArcadeText(16, 27, "5/PB15 RESUME", 1);
        ArcadeText(16, 39, "1 RESTART", 1);
        ArcadeText(16, 51, "9 MENU", 1);
        break;
    case LOST: {
        char line[22];
        ArcadeText(37, 8, "GAME OVER", 1);
        sprintf(line, "SCORE %lu", (unsigned long)distanceMeters);
        ArcadeText(8, 26, line, 1);
        sprintf(line, "BEST  %lu", (unsigned long)bestScore);
        ArcadeText(8, 37, line, 1);
        ArcadeText(6, 54, "5/PB15 RETRY 9 MENU", 1);
        break;
    }
    }
    ArcadePresent();
}

/* 離開賽車時停止音效，關閉四顆護盾 LED 與七段顯示。 */
void RacingExit(void)
{
    ArcadeBeep(0);
    ArcadeLEDs(0);
    ArcadeSevenSegment(0, 0);
}
