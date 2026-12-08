#include <stdio.h>
#include <string.h>
#include "Arcade.h"

#define PLAYER_X 12
#define OBSTACLE_POOL 8U
#define MAX_SPEED 180U
#define BOOST_STEPS (1000U / RACING_STEP_MS)
#define RESPAWN_STEPS (1000U / RACING_STEP_MS)

typedef enum { CHOOSE, RUNNING, PAUSED, WON, LOST } RaceScreen;

typedef struct {
    uint16_t goal;
    uint8_t minGap;
    uint8_t maxGap;
    const char *name;
} Difficulty;

typedef struct {
    uint32_t encounterMm;
    uint8_t lanes;
    uint8_t barrierLane;
} Traffic;

static const Difficulty difficulties[] = {
    {600U, 65U, 90U, "EASY"},
    {900U, 50U, 70U, "NORMAL"},
    {1200U, 40U, 60U, "HARD"}
};
static const uint8_t laneY[] = {20U, 37U, 54U};
static const uint8_t car[] = {0x38, 0x7C, 0xFE, 0x7F, 0x63, 0x63, 0x63,
                              0x63, 0x63, 0x63, 0x7F, 0xFE, 0x7C, 0x38};
static RaceScreen screen;
static Traffic traffic[OBSTACLE_POOL];
static uint32_t randomState;
static uint32_t distanceMm;
static uint32_t nextSpawnMm;
static uint16_t speed;
static uint16_t bestScore;
static uint8_t difficulty;
static uint8_t lives;
static uint8_t nitro;
static uint8_t lane;
static uint8_t boost;
static uint8_t invulnerable;

static uint32_t NextRandom(void)
{
    randomState ^= randomState << 13;
    randomState ^= randomState >> 17;
    randomState ^= randomState << 5;
    return randomState;
}

static unsigned int Score(void)
{
    return (unsigned int)(distanceMm / 1000U) +
           (screen == WON ? (unsigned int)lives * 100U : 0U);
}

static void StartRace(void)
{
    memset(traffic, 0, sizeof(traffic));
    distanceMm = 0;
    nextSpawnMm = 4000U;
    speed = 0;
    lives = 3;
    nitro = 3;
    lane = 1;
    boost = 0;
    invulnerable = 0;
    screen = RUNNING;
    ArcadeRaceIndicators(lives, speed);
}

void RacingInit(uint32_t seed)
{
    randomState = seed ? seed : 1U;
    difficulty = 1;
    screen = CHOOSE;
}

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
        } else if (key == 2U && lane > 0U) {
            --lane;
        } else if (key == 8U && lane < 2U) {
            ++lane;
        } else if (key == 1U && nitro > 0U && boost == 0U) {
            --nitro;
            boost = BOOST_STEPS;
            ArcadeBeep(65);
        }
        break;
    case PAUSED:
        if (key == 9U) return 0U;
        if (key == 5U) screen = RUNNING;
        if (key == 1U) StartRace();
        break;
    case WON:
    case LOST:
        if (key == 9U) return 0U;
        if (key == 5U) StartRace();
        break;
    }
    return 1U;
}

static void SpawnTraffic(void)
{
    const Difficulty *rules = &difficulties[difficulty];
    uint8_t index;

    for (index = 0; index < OBSTACLE_POOL; ++index) {
        Traffic *batch = &traffic[index];
        uint8_t first;

        if (batch->lanes != 0U) continue;

        first = (uint8_t)(NextRandom() % 3U);
        batch->lanes = (uint8_t)(1U << first);
        batch->barrierLane = 3U;
        if ((NextRandom() % 3U) <= difficulty) {
            uint8_t second = (uint8_t)((first + 1U + NextRandom() % 2U) % 3U);
            batch->lanes |= (uint8_t)(1U << second);
            batch->barrierLane = second;
        }
        batch->encounterMm = distanceMm + 55000U;
        break;
    }

    /* At 180 km/h, even the 40 m minimum gives 800 ms between batches. */
    nextSpawnMm = distanceMm +
        1000U * (rules->minGap + NextRandom() % (rules->maxGap - rules->minGap + 1U));
}

static int TrafficX(const Traffic *batch)
{
    return PLAYER_X + ((int32_t)batch->encounterMm - (int32_t)distanceMm) / 500;
}

static void TestCollisions(void)
{
    uint8_t index;
    uint8_t laneMask = (uint8_t)(1U << lane);

    for (index = 0; index < OBSTACLE_POOL; ++index) {
        Traffic *batch = &traffic[index];
        int x;

        if (batch->lanes == 0U) continue;
        x = TrafficX(batch);
        if (x <= -14) {
            batch->lanes = 0;
        } else if (!invulnerable && (batch->lanes & laneMask) &&
                   x < PLAYER_X + 14 && x + 14 > PLAYER_X) {
            batch->lanes &= (uint8_t)~laneMask;
            --lives;
            speed /= 2U;
            invulnerable = RESPAWN_STEPS;
            ArcadeBeep(160);
        }
    }
}

void RacingUpdate(uint16_t throttle, uint8_t brake)
{
    uint16_t target;

    if (screen != RUNNING) return;

    target = (uint16_t)((uint32_t)throttle * 135U / 4095U);
    if (boost) {
        target += 45U;
        --boost;
    }
    if (brake) target = 0;
    if (speed < target) {
        speed += (uint16_t)((target - speed >= 2) ? 2U : 1U);
    } else if (speed > target) {
        uint16_t decel = brake ? 5U : 2U;
        speed = speed - target > decel ? speed - decel : target;
    }
    if (speed > MAX_SPEED) speed = MAX_SPEED;

    if (invulnerable) --invulnerable;
    /* km/h to mm travelled in one 20 ms step. */
    distanceMm += (uint32_t)speed * RACING_STEP_MS * 5U / 18U;
    if (distanceMm >= nextSpawnMm) SpawnTraffic();
    TestCollisions();

    if (lives == 0U) {
        screen = LOST;
    } else if (distanceMm >= (uint32_t)difficulties[difficulty].goal * 1000U) {
        distanceMm = (uint32_t)difficulties[difficulty].goal * 1000U;
        screen = WON;
    }

    if ((screen == WON || screen == LOST) && Score() > bestScore) {
        bestScore = (uint16_t)Score();
    }
    ArcadeRaceIndicators(lives, speed);
}

static void DrawCar(int x, uint8_t y, uint8_t player)
{
    uint8_t col;
    uint8_t row;

    for (col = 0; col < sizeof(car); ++col) {
        uint8_t pixels = car[col];
        if (player && col >= 2U && col <= 11U) pixels &= 0xE7U;
        if (x + col < 0 || x + col >= 128) continue;
        for (row = 0; row < 8U; ++row) {
            if (pixels & (1U << row)) ArcadePixel((uint8_t)(x + col), y - 4U + row, 1);
        }
    }
}

static void DrawBarrier(int x, uint8_t y)
{
    uint8_t row;
    uint8_t col;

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

static void DrawRace(void)
{
    char distance[16];
    uint8_t x;
    uint8_t index;

    ArcadeText(2, 2, "HP", 1);
    ArcadeText(35, 2, "N2", 1);
    for (index = 0; index < 3U; ++index) {
        uint8_t col;
        uint8_t row;
        for (col = 0; col < 4U; ++col) {
            for (row = 0; row < 4U; ++row) {
                if (index < lives) ArcadePixel(16U + index * 5U + col, 3U + row, 1);
                if (index < nitro || col == 0U || col == 3U || row == 0U || row == 3U) {
                    ArcadePixel(49U + index * 5U + col, 3U + row, 1);
                }
            }
        }
    }
    sprintf(distance, "%lu/%uM", (unsigned long)(distanceMm / 1000U),
            (unsigned int)difficulties[difficulty].goal);
    ArcadeText((uint8_t)(127U - strlen(distance) * 6U), 2, distance, 1);

    for (x = 0; x < 128U; ++x) {
        ArcadePixel(x, 12, 1);
        ArcadePixel(x, 61, 1);
        if ((x + distanceMm / 500U) % 12U < 6U) {
            ArcadePixel(x, 28, 1);
            ArcadePixel(x, 45, 1);
        }
    }
    for (index = 0; index < OBSTACLE_POOL; ++index) {
        uint8_t obstacleLane;
        int position = TrafficX(&traffic[index]);
        for (obstacleLane = 0; obstacleLane < 3U; ++obstacleLane) {
            if (!(traffic[index].lanes & (1U << obstacleLane))) continue;
            if (obstacleLane == traffic[index].barrierLane) {
                DrawBarrier(position, laneY[obstacleLane]);
            } else {
                DrawCar(position, laneY[obstacleLane], 0);
            }
        }
    }
    if ((invulnerable / 5U) % 2U == 0U) DrawCar(PLAYER_X, laneY[lane], 1);
}

void RacingRender(void)
{
    ArcadeClear();
    switch (screen) {
    case CHOOSE:
        ArcadeText(46, 0, "RACING", 1);
        ArcadeText(34, 10, "DIFFICULTY", 1);
        ArcadeText(0, 20, "2/8 LANE  5 BRAKE", 1);
        ArcadeText(0, 30, "VR1 SPEED  1 NITRO", 1);
        ArcadeText(46, 43, difficulties[difficulty].name, 1);
        ArcadeText(0, 56, "2/8  5 START  9 BACK", 1);
        break;
    case RUNNING:
        DrawRace();
        break;
    case PAUSED:
        ArcadeText(28, 8, "RACING PAUSE", 1);
        ArcadeText(16, 27, "5 RESUME", 1);
        ArcadeText(16, 39, "1 RESTART", 1);
        ArcadeText(16, 51, "9 MENU", 1);
        break;
    case WON:
    case LOST: {
        char line[20];

        ArcadeText(40, 8, screen == WON ? "FINISHED" : "GAME OVER", 1);
        sprintf(line, "SCORE %u", Score());
        ArcadeText(16, 26, line, 1);
        sprintf(line, "BEST  %u", (unsigned int)bestScore);
        ArcadeText(16, 37, line, 1);
        ArcadeText(6, 54, "5 RETRY  9 MENU", 1);
        break;
    }
    }
    ArcadePresent();
}

void RacingExit(void)
{
    ArcadeBeep(0);
    ArcadeRaceIndicators(0, 0);
}
