#include <stdio.h>
#include <string.h>
#include "Arcade.h"

#define WIDTH 19U
#define HEIGHT 11U
#define CELLS (WIDTH * HEIGHT)
#define NONE 255U
#define START (WIDTH + 1U)
#define TRAP 1U
#define BATTERY 2U

typedef enum { CHOOSE, PLAY, PAUSE, WIN, LOSE } MazeScreen;

typedef struct {
    const char *name;
    uint8_t seconds;
    uint8_t lives;
    uint8_t enemySteps;
    uint8_t traps;
} MazeRules;

static const MazeRules rules[] = {
    {"EASY", 90, 3, 30, 1}, {"NORMAL", 75, 3, 22, 2}, {"HARD", 60, 2, 15, 3}
};
static const int8_t offsets[] = {-(int)WIDTH, -1, 1, WIDTH};
static const uint8_t directionKeys[] = {2, 4, 6, 8};
static uint8_t passages[CELLS];
static uint8_t objects[CELLS];
static uint8_t explored[CELLS];
static uint8_t distance[CELLS];
static uint8_t fromStart[CELLS];
static uint8_t fromExit[CELLS];
static uint8_t queue[CELLS];
static uint32_t rng;
static uint16_t best;
static uint16_t stepsLeft;
static uint8_t difficulty;
static uint8_t player, enemy, enemyStart, exitCell, keyCell;
static uint8_t lives, power, hasKey, light, invulnerable;
static uint8_t enemyTimer, warningTimer, repeatTimer;
static MazeScreen screen;

static uint32_t Random(void)
{
    rng ^= rng << 13;
    rng ^= rng >> 17;
    rng ^= rng << 5;
    return rng;
}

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

static uint8_t PickObjectCell(uint8_t trap)
{
    uint8_t cell;
    uint8_t chosen = NONE;
    uint8_t count = 0;

    for (cell = 0; cell < CELLS; ++cell) {
        uint8_t onKeyPath;
        uint8_t onExitPath;

        if (!passages[cell] || objects[cell] || cell == START ||
            cell == keyCell || cell == exitCell || cell == enemyStart) continue;
        onKeyPath = fromStart[cell] + distance[cell] == fromStart[keyCell];
        onExitPath = fromExit[cell] + distance[cell] == fromExit[keyCell];
        if (trap && (onKeyPath || onExitPath)) continue;
        if (Random() % ++count == 0U) chosen = cell;
    }
    return chosen;
}

static void Generate(void)
{
    uint8_t cell;
    uint8_t traps;
    uint8_t count = 0;

    Carve();
    memset(objects, 0, sizeof(objects));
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
    Flood(exitCell, fromExit);
    Flood(keyCell, distance);

    count = 0;
    enemyStart = NONE;
    for (cell = 0; cell < CELLS; ++cell) {
        if (cell != keyCell && cell != exitCell && fromStart[cell] != NONE &&
            fromStart[cell] >= 10U && Random() % ++count == 0U) {
            enemyStart = cell;
        }
    }
    cell = PickObjectCell(0);
    if (cell != NONE) objects[cell] = BATTERY;
    for (traps = 0; traps < rules[difficulty].traps; ++traps) {
        cell = PickObjectCell(1);
        if (cell == NONE) break;
        objects[cell] = TRAP;
    }
}

static uint8_t Radius(void)
{
    return power ? light : 1U;
}

static void Reveal(void)
{
    uint8_t cell;

    for (cell = 0; cell < CELLS; ++cell) {
        uint8_t dir;

        if (distance[cell] > Radius()) continue;
        explored[cell] = 1;
        for (dir = 0; dir < 4U; ++dir) {
            uint8_t neighbor = (uint8_t)(cell + offsets[dir]);
            if (!passages[neighbor]) explored[neighbor] = 1;
        }
    }
}

static uint16_t Seconds(void)
{
    return (stepsLeft + 49U) / 50U;
}

static unsigned int Score(void)
{
    return screen == WIN ? Seconds() * 10U + lives * 100U : 0U;
}

static void Start(void)
{
    Generate();
    memset(explored, 0, sizeof(explored));
    player = START;
    enemy = enemyStart;
    lives = rules[difficulty].lives;
    stepsLeft = rules[difficulty].seconds * 50U;
    power = 100;
    hasKey = invulnerable = warningTimer = repeatTimer = 0;
    light = 2;
    enemyTimer = rules[difficulty].enemySteps;
    Flood(player, distance);
    Reveal();
    ArcadeBeep(0);
    ArcadeIndicators(lives, Seconds());
    screen = PLAY;
}

static void CheckContact(void)
{
    if (invulnerable || (player != enemy && objects[player] != TRAP)) return;
    if (objects[player] == TRAP) objects[player] = 0;

    --lives;
    player = START;
    enemy = enemyStart;
    enemyTimer = rules[difficulty].enemySteps;
    warningTimer = 40;
    invulnerable = 50;
    Flood(player, distance);
    ArcadeBeep(130);
}

static void Move(uint8_t dir)
{
    uint8_t next = (uint8_t)(player + offsets[dir]);

    if (!passages[next]) return;
    player = next;
    Flood(player, distance);
    Reveal();
    if (objects[player] == BATTERY) {
        power = power > 70U ? 100U : power + 30U;
        objects[player] = 0;
    }
    CheckContact();
}

static uint8_t Direction(uint8_t key)
{
    uint8_t dir;

    for (dir = 0; dir < 4U; ++dir) {
        if (directionKeys[dir] == key) return dir;
    }
    return NONE;
}

void MazeInit(uint32_t seed)
{
    rng = seed ? seed : 1U;
    difficulty = 1;
    screen = CHOOSE;
}

uint8_t MazeKey(uint8_t key)
{
    switch (screen) {
    case CHOOSE:
        if (key == 9U) return 0;
        if (key == 2U && difficulty) --difficulty;
        if (key == 8U && difficulty < 2U) ++difficulty;
        if (key == 5U) Start();
        break;
    case PLAY:
        if (key == 9U) {
            screen = PAUSE;
            ArcadeBeep(0);
        } else if (key == 5U && player == keyCell && !hasKey) {
            hasKey = 1;
            ArcadeBeep(50);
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
        if (key == 1U) Start();
        break;
    case WIN:
    case LOSE:
        if (key == 9U) return 0;
        if (key == 5U) Start();
        break;
    }
    return 1;
}

static void MoveEnemy(void)
{
    uint8_t dir;

    for (dir = 0; dir < 4U; ++dir) {
        uint8_t next = (uint8_t)(enemy + offsets[dir]);
        if (distance[next] < distance[enemy]) {
            enemy = next;
            break;
        }
    }
}

void MazeUpdate(uint16_t adc, uint8_t heldKey)
{
    uint8_t dir;
    uint8_t drain;

    if (screen != PLAY) return;
    light = adc < 1365U ? 2U : adc < 2730U ? 4U : 6U;
    --stepsLeft;
    if (stepsLeft % 50U == 0U) {
        drain = light == 6U ? 4U : light / 2U;
        power = power > drain ? power - drain : 0U;
    }

    if (invulnerable) --invulnerable;
    dir = Direction(heldKey);
    if (repeatTimer) --repeatTimer;
    if (dir != NONE && !repeatTimer && lives) {
        Move(dir);
        repeatTimer = 7;
    }
    if (--enemyTimer == 0U) {
        MoveEnemy();
        enemyTimer = rules[difficulty].enemySteps;
    }
    if (lives) CheckContact();
    Reveal();

    if (warningTimer) --warningTimer;
    if (!warningTimer && distance[enemy] <= 3U) {
        warningTimer = 40;
        ArcadeBeep(35);
    }

    if (!lives || !stepsLeft) {
        screen = LOSE;
    } else if (hasKey && player == exitCell) {
        screen = WIN;
        if (Score() > best) best = (uint16_t)Score();
    }
    ArcadeIndicators(lives, Seconds());
}

static void Pixel(uint8_t x, uint8_t y)
{
    ArcadePixel(x, y, 1);
}

static void Symbol(uint8_t x, uint8_t y, uint8_t kind)
{
    static const uint8_t rows[][5] = {
        {31, 31, 31, 31, 31}, /* wall */
        {4, 4, 31, 4, 4},     /* player */
        {17, 10, 4, 10, 17},  /* pursuer */
        {4, 10, 17, 10, 4},   /* key */
        {31, 17, 21, 17, 31}, /* locked exit */
        {31, 17, 17, 17, 31}, /* open exit */
        {4, 4, 10, 10, 31},   /* trap */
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

static void DrawMaze(void)
{
    uint8_t cell;
    uint8_t x;
    uint8_t y;

    for (cell = 0; cell < CELLS; ++cell) {
        uint8_t visible;

        if (!explored[cell]) continue;
        x = 2U + (cell % WIDTH) * 5U;
        y = 4U + (cell / WIDTH) * 5U;
        visible = distance[cell] <= Radius();
        if (!passages[cell]) Symbol(x, y, 0);
        else if (cell == player) Symbol(x, y, 1);
        else if (visible && cell == enemy) Symbol(x, y, 2);
        else if (visible && cell == keyCell && !hasKey) Symbol(x, y, 3);
        else if (visible && cell == exitCell) Symbol(x, y, hasKey ? 5U : 4U);
        else if (visible && objects[cell] == TRAP) Symbol(x, y, 6);
        else if (visible && objects[cell] == BATTERY) Symbol(x, y, 7);
        else if (!visible) Pixel(x + 2U, y + 2U);
    }

    ArcadeText(99, 4, "PWR", 1);
    for (x = 99; x < 125U; ++x) {
        for (y = 14; y < 21U; ++y) {
            if (y == 14U || y == 20U || x == 99U || x == 124U ||
                x - 100 < (int)(power * 24U / 100U)) Pixel(x, y);
        }
    }

    ArcadeText(99, 29, hasKey ? "KEY+" : "KEY-", 1);
    ArcadeText(99, 45, "HP", 1);
    for (x = 0; x < lives; ++x) {
        Symbol(99U + x * 7U, 54, 1);
    }
}

void MazeRender(void)
{
    ArcadeClear();
    switch (screen) {
    case CHOOSE:
        ArcadeText(31, 0, "MAZE ESCAPE", 1);
        ArcadeText(34, 10, "DIFFICULTY", 1);
        ArcadeText(2, 22, "2468 MOVE  5 KEY", 1);
        ArcadeText(2, 32, "VR1 LIGHT", 1);
        ArcadeText(46, 43, rules[difficulty].name, 1);
        ArcadeText(2, 56, "2/8  5 START  9 BACK", 1);
        break;
    case PLAY:
        DrawMaze();
        break;
    case PAUSE:
        ArcadeText(34, 8, "MAZE PAUSE", 1);
        ArcadeText(16, 27, "5 RESUME", 1);
        ArcadeText(16, 39, "1 RESTART", 1);
        ArcadeText(16, 51, "9 MENU", 1);
        break;
    case WIN:
    case LOSE: {
        char line[16];

        ArcadeText(37, 8, screen == WIN ? "ESCAPED" : "GAME OVER", 1);
        sprintf(line, "SCORE %u", Score());
        ArcadeText(16, 26, line, 1);
        sprintf(line, "BEST  %u", (unsigned int)best);
        ArcadeText(16, 37, line, 1);
        ArcadeText(6, 54, "5 RETRY  9 MENU", 1);
        break;
    }
    }
    ArcadePresent();
}

void MazeExit(void)
{
    ArcadeBeep(0);
    ArcadeIndicators(0, 0);
}
