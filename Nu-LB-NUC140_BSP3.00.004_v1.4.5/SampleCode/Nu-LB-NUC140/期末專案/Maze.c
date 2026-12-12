#include <stdio.h>
#include <string.h>
#include "Arcade.h"

#define WIDTH 19U
#define HEIGHT 11U
#define CELLS (WIDTH * HEIGHT)
#define NONE 255U
#define START (WIDTH + 1U)
#define STEPS_PER_SECOND (1000U / ARCADE_STEP_MS)
#define MAZE_UNLIMITED_POWER 1

typedef enum { CHOOSE, PLAY, PAUSE, LOSE } MazeScreen;

typedef struct {
    const char *name;
    uint16_t seconds;
} MazeRules;

static const MazeRules rules[] = {
    {"easy", 300}, {"normal", 180}, {"hard", 120}
};
static const int8_t offsets[] = {-(int)WIDTH, -1, 1, WIDTH};
static const uint8_t directionKeys[] = {2, 4, 6, 8};
static uint8_t passages[CELLS];
static uint8_t fromStart[CELLS];
static uint8_t queue[CELLS];
static uint32_t rng;
static uint32_t level, score, best;
static uint32_t stepsLeft;
static uint8_t difficulty;
static uint8_t player, exitCell, keyCell, batteryCell;
static uint8_t power, hasKey, viewRadius;
static uint8_t repeatTimer;
static MazeScreen screen;

/* 產生下一個偽隨機數，供迷宮與物品位置選擇使用。 */
static uint32_t Random(void)
{
    rng ^= rng << 13;
    rng ^= rng >> 17;
    rng ^= rng << 5;
    return rng;
}

/* 從指定通道格執行 BFS，將各格最短距離寫入 result。 */
static void Flood(uint8_t start, uint8_t *result)
{
    uint8_t head = 0;
    uint8_t tail = 0;

    memset(result, NONE, CELLS);
    result[start] = 0;
    queue[tail++] = start;
    while (head < tail) {
        uint8_t cell = queue[head++];
        uint8_t dir;

        for (dir = 0; dir < 4U; ++dir) {
            uint8_t next = (uint8_t)(cell + offsets[dir]);

            /* The outer border is never a passage. */
            if (passages[next] && result[next] == NONE) {
                result[next] = result[cell] + 1U;
                queue[tail++] = next;
            }
        }
    }
}

/* 使用迭代式 DFS 挖出連通迷宮，保留外圈牆壁。 */
static void Carve(void)
{
    uint8_t rooms[45];
    uint8_t depth = 1;

    memset(passages, 0, sizeof(passages));
    rooms[0] = START;
    passages[START] = 1;
    while (depth) {
        uint8_t current = rooms[depth - 1U];
        uint8_t dir;
        uint8_t choices[4];
        uint8_t count = 0;

        for (dir = 0; dir < 4U; ++dir) {
            int x = current % WIDTH;
            int y = current / WIDTH;
            int next = current + 2 * offsets[dir];

            if ((dir == 0U && y < 3) || (dir == 1U && x < 3) ||
                (dir == 2U && x > (int)WIDTH - 4) ||
                (dir == 3U && y > (int)HEIGHT - 4)) continue;
            if (!passages[next]) choices[count++] = dir;
        }

        if (!count) {
            --depth;
        } else {
            int step = offsets[choices[Random() % count]];
            uint8_t next = (uint8_t)(current + 2 * step);

            passages[current + step] = 1;
            passages[next] = 1;
            rooms[depth++] = next;
        }
    }
}

/* 從可通行且未放置起點、鑰匙或出口的格子選出電池位置。 */
static uint8_t PickBatteryCell(void)
{
    uint8_t cell;
    uint8_t chosen = NONE;
    uint8_t count = 0;

    for (cell = 0; cell < CELLS; ++cell) {
        if (!passages[cell] || cell == START || cell == keyCell || cell == exitCell) continue;
        if (Random() % ++count == 0U) chosen = cell;
    }
    return chosen;
}

/* 產生新迷宮並選定出口、鑰匙與電池位置。 */
static void Generate(void)
{
    uint8_t cell;
    uint8_t count = 0;

    Carve();
    Flood(START, fromStart);
    exitCell = START;
    for (cell = 0; cell < CELLS; ++cell) {
        if (fromStart[cell] != NONE && fromStart[cell] > fromStart[exitCell]) {
            exitCell = cell;
        }
    }
    keyCell = NONE;
    for (cell = 0; cell < CELLS; ++cell) {
        if (cell != exitCell && fromStart[cell] != NONE &&
            fromStart[cell] >= fromStart[exitCell] / 2U &&
            (cell % WIDTH) % 2U && (cell / WIDTH) % 2U) {
            if (Random() % ++count == 0U) keyCell = cell;
        }
    }
    batteryCell = PickBatteryCell();
}

/* 取得目前視窗半徑，電量歸零時縮至一格半徑。 */
static uint8_t ViewRadius(void)
{
    return power ? viewRadius : 1U;
}

/* 將剩餘遊戲步數換算成向上取整的倒數秒數。 */
static uint16_t Seconds(void)
{
    return (uint16_t)((stepsLeft + STEPS_PER_SECOND - 1U) / STEPS_PER_SECOND);
}

/* 產生本關迷宮，重設玩家、倒數、電量與鑰匙狀態。 */
static void StartLevel(void)
{
    Generate();
    player = START;
    stepsLeft = rules[difficulty].seconds * STEPS_PER_SECOND;
    power = 100;
    hasKey = repeatTimer = 0;
    viewRadius = 2;
    ArcadeSevenSegment(Seconds(), 1U);
    screen = PLAY;
}

/* 從第 1 關開始新局，清除累積分數。 */
static void StartRun(void)
{
    level = 1;
    score = 0;
    ArcadeBeep(0);
    StartLevel();
}

/* 累加通關與剩餘時間獎勵，再建立下一關。 */
static void ClearLevel(void)
{
    score += 100U + (stepsLeft / STEPS_PER_SECOND) * 10U;
    if (score > best) best = score;
    ++level;
    StartLevel();
    ArcadeBeep(100);
}

/* 嘗試沿指定方向移動一格，走到鑰匙或電池時自動拾取。 */
static void Move(uint8_t dir)
{
    uint8_t next = (uint8_t)(player + offsets[dir]);

    if (!passages[next]) return;
    player = next;
    if (player == keyCell && !hasKey) {
        hasKey = 1;
        ArcadeBeep(50);
    }
    if (player == batteryCell) {
        power = power > 70U ? 100U : power + 30U;
        batteryCell = NONE;
    }
}

/* 將方向鍵 2、4、6、8 轉成方向索引，其餘按鍵回傳 NONE。 */
static uint8_t Direction(uint8_t key)
{
    uint8_t dir;

    for (dir = 0; dir < 4U; ++dir) {
        if (directionKeys[dir] == key) return dir;
    }
    return NONE;
}

/* 設定隨機種子與預設難度，進入迷宮準備畫面。 */
void MazeInit(uint32_t seed)
{
    rng = seed ? seed : 1U;
    difficulty = 1;
    screen = CHOOSE;
}

/* 處理移動、難度、暫停及重玩，回傳 0 表示返回主選單。 */
uint8_t MazeKey(uint8_t key)
{
    switch (screen) {
    case CHOOSE:
        if (key == 9U) return 0;
        if (key == 2U && difficulty) --difficulty;
        if (key == 8U && difficulty < 2U) ++difficulty;
        if (key == 5U) StartRun();
        break;
    case PLAY:
        if (key == 9U) {
            screen = PAUSE;
            ArcadeBeep(0);
        } else {
            uint8_t dir = Direction(key);
            if (dir != NONE) {
                Move(dir);
                repeatTimer = 7;
            }
        }
        break;
    case PAUSE:
        if (key == 9U) return 0;
        if (key == 5U) screen = PLAY;
        if (key == 1U) StartRun();
        break;
    case LOSE:
        if (key == 9U) return 0;
        if (key == 5U) StartRun();
        break;
    }
    return 1;
}

/* 每個遊戲步進更新視窗、倒數、連續移動及通關判斷。 */
void MazeUpdate(uint16_t adc, uint8_t heldKey)
{
    uint8_t dir;
    uint8_t drain;

    if (screen != PLAY) return;
    viewRadius = adc < 1365U ? 1U : adc < 2730U ? 2U : 3U;
    --stepsLeft;
    if (!MAZE_UNLIMITED_POWER && stepsLeft % STEPS_PER_SECOND == 0U) {
        drain = ViewRadius() == 3U ? 4U : ViewRadius();
        power = power > drain ? power - drain : 0U;
    }

    dir = Direction(heldKey);
    if (repeatTimer) --repeatTimer;
    if (dir != NONE && !repeatTimer) {
        Move(dir);
        repeatTimer = 7;
    }

    if (!stepsLeft) {
        screen = LOSE;
    } else if (hasKey && player == exitCell) {
        ClearLevel();
        return;
    }
    ArcadeSevenSegment(Seconds(), 1U);
}

/* 在指定座標畫一個亮像素，供迷宮圖形繪製使用。 */
static void Pixel(uint8_t x, uint8_t y)
{
    ArcadePixel(x, y, 1);
}

/* 依圖樣種類繪製一個 5×5 像素的牆、玩家或物品。 */
static void Symbol(uint8_t x, uint8_t y, uint8_t kind)
{
    static const uint8_t rows[][5] = {
        {31, 31, 31, 31, 31}, /* wall */
        {4, 4, 31, 4, 4},     /* player */
        {4, 10, 17, 10, 4},   /* key */
        {31, 17, 21, 17, 31}, /* locked exit */
        {31, 17, 17, 17, 31}, /* open exit */
        {0, 0, 31, 0, 0}      /* battery */
    };
    uint8_t row;
    uint8_t col;

    for (row = 0; row < 5U; ++row) {
        for (col = 0; col < 5U; ++col) {
            if (rows[kind][row] & (1U << col)) Pixel(x + col, y + row);
        }
    }
}

/* 只繪製玩家附近的局部迷宮，以及電量和鑰匙資訊。 */
static void DrawMaze(void)
{
    int radius = ViewRadius();
    int playerX = player % WIDTH;
    int playerY = player / WIDTH;
    int dx;
    int dy;
    uint8_t x;
    uint8_t y;

    for (dy = -radius; dy <= radius; ++dy) {
        for (dx = -radius; dx <= radius; ++dx) {
            int mapX = playerX + dx;
            int mapY = playerY + dy;
            uint8_t cell;

            if (mapX < 0 || mapX >= (int)WIDTH ||
                mapY < 0 || mapY >= (int)HEIGHT) continue;
            cell = (uint8_t)(mapY * WIDTH + mapX);
            x = (uint8_t)(47 + dx * 5);
            y = (uint8_t)(29 + dy * 5);

            if (!passages[cell]) Symbol(x, y, 0);
            else if (cell == player) Symbol(x, y, 1);
            else if (cell == keyCell && !hasKey) Symbol(x, y, 2);
            else if (cell == exitCell) Symbol(x, y, hasKey ? 4U : 3U);
            else if (cell == batteryCell) Symbol(x, y, 5);
        }
    }

    ArcadeText(99, 4, "PWR", 1);
    for (x = 99; x < 125U; ++x) {
        for (y = 14; y < 21U; ++y) {
            if (y == 14U || y == 20U || x == 99U || x == 124U ||
                x - 100 < (int)(power * 24U / 100U)) Pixel(x, y);
        }
    }

    ArcadeText(99, 29, hasKey ? "KEY+" : "KEY-", 1);
}

/* 在指定兩行顯示目前關卡與累積分數。 */
static void DrawProgress(uint8_t levelY, uint8_t scoreY)
{
    char line[17];

    sprintf(line, "LEVEL %lu", (unsigned long)level);
    ArcadeText(2, levelY, line, 1);
    sprintf(line, "SCORE %lu", (unsigned long)score);
    ArcadeText(2, scoreY, line, 1);
}

/* 依目前狀態繪製準備、迷宮、暫停或結算畫面。 */
void MazeRender(void)
{
    ArcadeClear();
    switch (screen) {
    case CHOOSE: {
        char difficultyLine[20];

        ArcadeText(31, 0, "MAZE ESCAPE", 1);
        sprintf(difficultyLine, "Difficult : %s", rules[difficulty].name);
        ArcadeText(2, 24, difficultyLine, 1);
        ArcadeText(2, 36, "2468 MOVE VR1 VIEW", 1);
        ArcadeText(2, 46, "2/8 DIFFICULTY", 1);
        ArcadeText(2, 56, "5/PB15 START 9 BACK", 1);
        break;
    }
    case PLAY:
        DrawMaze();
        DrawProgress(49, 57);
        break;
    case PAUSE:
        ArcadeText(34, 8, "MAZE PAUSE", 1);
        ArcadeText(16, 27, "5/PB15 RESUME", 1);
        ArcadeText(16, 39, "1 RESTART", 1);
        ArcadeText(16, 51, "9 MENU", 1);
        break;
    case LOSE: {
        char line[17];

        ArcadeText(37, 5, "GAME OVER", 1);
        DrawProgress(17, 28);
        sprintf(line, "BEST  %lu", (unsigned long)best);
        ArcadeText(2, 39, line, 1);
        ArcadeText(6, 54, "5/PB15 RETRY 9 MENU", 1);
        break;
    }
    }
    ArcadePresent();
}

/* 離開迷宮時停止蜂鳴器並關閉七段倒數顯示。 */
void MazeExit(void)
{
    ArcadeBeep(0);
    ArcadeSevenSegment(0U, 0U);
}
