#include <stdio.h>
#include <string.h>
#include "Arcade.h"

#define UNIT 256
#define COLS 8U
#define ROWS 4U
#define BALLS 3U
#define DROPS 2U
#define BALL_RADIUS UNIT
#define PADDLE_Y 57
#define WALL_LEFT 2
#define WALL_RIGHT 125
#define WALL_TOP 10
#define FLOOR_Y 62
#define SPEED_LIMIT 108U
#define WIDE_STEPS (10000U / ARCADE_STEP_MS)

typedef enum { CHOOSE, SERVE, PLAY, PAUSE, WON, LOST } Screen;

typedef struct {
    const char *name;
    uint8_t lives, width, speed;
} Rules;

typedef struct {
    int32_t x, y;
    int16_t vx, vy;
    uint8_t speed, active;
} Ball;

typedef struct {
    uint8_t x;
    uint16_t y;
    char type;
} Drop;

static const Rules rules[] = {
    {"EASY", 3, 32, 54}, {"NORMAL", 3, 26, 68}, {"HARD", 2, 22, 81}
};
/* A W or M cell has one hit point and drops the named power-up. */
static const char layouts[3][ROWS][COLS + 1U] = {
    {"111W1111", "11111111", "11111111", "........"},
    {"2.2.W.1.", ".2.2.1.M", "1.1.1.1.", ".1.1.1.1"},
    {"11W22M11", ".122221.", "..1221..", "...11..."}
};

static Ball balls[BALLS];
static Drop drops[DROPS];
static uint8_t bricks[ROWS * COLS];
static uint16_t best[3];
static uint16_t score;
static uint16_t wideSteps;
static uint16_t pot;
static uint8_t level, difficulty, lives, bricksLeft;
static uint8_t paddleX, paddleWidth, rescueAvailable, rescueArmed;
static Screen screen, previousScreen;

static void ShowScore(void)
{
    ArcadeIndicators(lives, score > 9999U ? 9999U : score);
    if (!lives) ArcadeSevenSegment(score > 9999U ? 9999U : score, 1U);
}

static void SetPaddle(void)
{
    paddleWidth = rules[difficulty].width + (wideSteps ? 8U : 0U);
    paddleX = (uint8_t)(WALL_LEFT + 1U +
        (uint32_t)pot * (WALL_RIGHT - WALL_LEFT - 1U - paddleWidth) / 4095U);
}

static void SetDirection(Ball *ball, int band)
{
    static const uint8_t horizontal[] = {0U, 38U, 67U, 81U};
    static const uint8_t vertical[] = {100U, 92U, 74U, 58U};
    uint8_t index = (uint8_t)(band < 0 ? -band : band);
    int32_t step = (int32_t)ball->speed * UNIT * ARCADE_STEP_MS / 1000;
    int16_t vx = (int16_t)(step * horizontal[index] / 100);

    ball->vx = band < 0 ? -vx : vx;
    ball->vy = (int16_t)(-step * vertical[index] / 100);
}

static void ResetServe(void)
{
    memset(balls, 0, sizeof(balls));
    memset(drops, 0, sizeof(drops));
    wideSteps = 0;
    SetPaddle();
    screen = SERVE;
}

static void StartLevel(void)
{
    uint8_t row;
    uint8_t col;

    bricksLeft = 0;
    for (row = 0; row < ROWS; ++row) {
        for (col = 0; col < COLS; ++col) {
            char cell = layouts[level - 1U][row][col];
            uint8_t hp = cell == '.' ? 0U : cell == '2' ? 2U : 1U;
            bricks[row * COLS + col] = hp;
            if (hp) ++bricksLeft;
        }
    }
    rescueAvailable = 1;
    rescueArmed = 0;
    ResetServe();
}

static void StartRun(void)
{
    score = 0;
    lives = rules[difficulty].lives;
    level = 1;
    ArcadeBeep(0);
    StartLevel();
    ShowScore();
}

static void Launch(void)
{
    Ball *ball = &balls[0];
    ball->active = 1;
    ball->x = (paddleX + paddleWidth / 2U) * UNIT;
    ball->y = (PADDLE_Y - 2) * UNIT;
    ball->speed = rules[difficulty].speed + (level - 1U) * 9U;
    SetDirection(ball, level == 2U ? -1 : 1);
    screen = PLAY;
}

void BreakoutConfirmButton(void)
{
    if (screen == SERVE) {
        Launch();
    } else {
        BreakoutKey(5U);
    }
}

void BreakoutInit(uint32_t seed)
{
    (void)seed;
    difficulty = 1;
    pot = 2048;
    screen = CHOOSE;
}

uint8_t BreakoutKey(uint8_t key)
{
    switch (screen) {
    case CHOOSE:
        if (key == 9U) return 0;
        if (key == 2U && difficulty) --difficulty;
        if (key == 8U && difficulty < 2U) ++difficulty;
        if (key == 5U) StartRun();
        break;
    case SERVE:
    case PLAY:
        if (key == 9U) {
            previousScreen = screen;
            screen = PAUSE;
            ArcadeBeep(0);
        } else if (key == 1U && screen == PLAY && rescueAvailable) {
            rescueAvailable = 0;
            rescueArmed = 1;
            ArcadeBeep(55);
        }
        break;
    case PAUSE:
        if (key == 9U) return 0;
        if (key == 1U) StartRun();
        if (key == 5U) screen = previousScreen;
        break;
    case WON:
    case LOST:
        if (key == 9U) return 0;
        if (key == 5U) StartRun();
        break;
    }
    return 1;
}

static int BrickX(uint8_t col)
{
    return 5 + col * 15;
}

static int BrickY(uint8_t row)
{
    return 13 + row * 7;
}

static int BrickAt(int32_t x, int32_t y)
{
    uint8_t row;
    uint8_t col;

    for (row = 0; row < ROWS; ++row) {
        int by = BrickY(row);
        if (y < (by - 1) * UNIT || y > (by + 5) * UNIT) continue;
        for (col = 0; col < COLS; ++col) {
            int bx = BrickX(col);
            uint8_t index = row * COLS + col;
            if (bricks[index] && x >= (bx - 1) * UNIT && x <= (bx + 12) * UNIT) {
                return index;
            }
        }
    }
    return -1;
}

static void DropItem(uint8_t col, uint8_t row, char type)
{
    uint8_t i;
    for (i = 0; i < DROPS; ++i) {
        if (drops[i].type == 0) {
            drops[i].type = type;
            drops[i].x = (uint8_t)(BrickX(col) + 6);
            drops[i].y = (uint16_t)((BrickY(row) + 5) * UNIT);
            break;
        }
    }
}

static void HitBrick(Ball *ball, uint8_t index)
{
    uint8_t row = index / COLS;
    uint8_t col = index % COLS;
    char cell = layouts[level - 1U][row][col];

    ArcadeBeep(20);
    if (--bricks[index]) return;

    --bricksLeft;
    score += cell == '2' ? 200U : 100U;
    if (cell == 'W' || cell == 'M') DropItem(col, row, cell);
    if (ball->speed < SPEED_LIMIT) {
        uint8_t speed = ball->speed + 1U;
        if (speed > SPEED_LIMIT) speed = SPEED_LIMIT;
        ball->vx = (int16_t)((int32_t)ball->vx * speed / ball->speed);
        ball->vy = (int16_t)((int32_t)ball->vy * speed / ball->speed);
        ball->speed = speed;
    }
}

static void MoveBall(Ball *ball)
{
    uint8_t sub;
    /* The capped speed is below three pixels per tick. */
    const uint8_t steps = (SPEED_LIMIT * ARCADE_STEP_MS + 999U) / 1000U;

    for (sub = 0; sub < steps; ++sub) {
        int32_t x = ball->x + ball->vx / steps;
        int32_t y = ball->y + ball->vy / steps;
        int sideBrick = -1;
        int brick;

        if (x < (WALL_LEFT + 2) * UNIT || x > (WALL_RIGHT - 2) * UNIT) {
            ball->vx = -ball->vx;
        } else {
            sideBrick = BrickAt(x, ball->y);
            if (sideBrick >= 0) {
                ball->vx = -ball->vx;
                HitBrick(ball, (uint8_t)sideBrick);
            } else {
                ball->x = x;
            }
        }

        if (y < (WALL_TOP + 2) * UNIT) {
            ball->vy = -ball->vy;
            continue;
        }

        brick = BrickAt(ball->x, y);
        if (brick >= 0) {
            ball->vy = -ball->vy;
            if (brick != sideBrick) HitBrick(ball, (uint8_t)brick);
            continue;
        }
        if (ball->vy > 0 && ball->y + BALL_RADIUS <= PADDLE_Y * UNIT &&
            y + BALL_RADIUS >= PADDLE_Y * UNIT &&
            ball->x + BALL_RADIUS >= paddleX * UNIT &&
            ball->x - BALL_RADIUS <= (paddleX + paddleWidth - 1) * UNIT) {
            int32_t offset = ball->x / UNIT - ((int)paddleX + paddleWidth / 2);
            int32_t band = offset * 8 / paddleWidth;
            if (band < -3) band = -3;
            if (band > 3) band = 3;
            ball->y = (PADDLE_Y - 2) * UNIT;
            SetDirection(ball, (int)band);
            continue;
        }
        ball->y = y;
        if (ball->y > FLOOR_Y * UNIT) {
            ball->active = 0;
            return;
        }
    }
}

static void Collect(char type)
{
    uint8_t i;
    uint8_t source = BALLS;
    uint8_t free = BALLS;

    ArcadeBeep(75);
    if (type == 'W') {
        wideSteps = WIDE_STEPS;
        SetPaddle();
        return;
    }
    for (i = 0; i < BALLS; ++i) {
        if (balls[i].active && source == BALLS) source = i;
        if (!balls[i].active && free == BALLS) free = i;
    }
    if (source != BALLS && free != BALLS) {
        Ball *copy = &balls[free];
        *copy = balls[source];
        SetDirection(copy, balls[source].vx >= 0 ? -2 : 2);
    }
}

static void MoveDrops(void)
{
    uint8_t i;
    for (i = 0; i < DROPS; ++i) {
        Drop *drop = &drops[i];
        if (!drop->type) continue;
        drop->y += UNIT / 2;
        if (drop->y >= (PADDLE_Y - 3) * UNIT && drop->y < (PADDLE_Y + 3) * UNIT &&
            drop->x + 2U >= paddleX && drop->x <= paddleX + paddleWidth + 1U) {
            char type = drop->type;
            drop->type = 0;
            Collect(type);
        } else if (drop->y >= FLOOR_Y * UNIT) {
            drop->type = 0;
        }
    }
}

void BreakoutUpdate(uint16_t adc, uint8_t heldKey)
{
    uint8_t i;
    uint8_t active = 0;
    uint8_t lastLost = 0;
    (void)heldKey;

    if (screen == CHOOSE || screen == SERVE || screen == PLAY) pot = adc;
    if (screen != SERVE && screen != PLAY) return;

    SetPaddle();
    if (screen == SERVE) return;
    if (wideSteps && --wideSteps == 0U) SetPaddle();

    for (i = 0; i < BALLS; ++i) {
        if (!balls[i].active) continue;
        MoveBall(&balls[i]);
        if (balls[i].active) ++active;
        else lastLost = i;
    }

    if (bricksLeft == 0U) {
        score += 500U;
        if (level == 3U) {
            screen = WON;
        } else {
            ++level;
            StartLevel();
        }
        ArcadeBeep(120);
    } else if (!active && rescueArmed) {
        Ball *ball = &balls[lastLost];
        rescueArmed = 0;
        ball->active = 1;
        ball->y = (FLOOR_Y - 2) * UNIT;
        SetDirection(ball, ball->vx < 0 ? -1 : 1);
        ArcadeBeep(60);
    } else if (!active) {
        if (--lives == 0U) screen = LOST;
        else ResetServe();
        ArcadeBeep(100);
    } else {
        MoveDrops();
    }
    if (score > best[difficulty]) best[difficulty] = score;
    ShowScore();
}

static void DrawBall(uint8_t x, uint8_t y)
{
    int8_t dx;
    int8_t dy;
    for (dy = -1; dy <= 1; ++dy) {
        for (dx = -1; dx <= 1; ++dx) {
            if (y + dy >= WALL_TOP && y + dy <= FLOOR_Y) ArcadePixel(x + dx, y + dy, 1);
        }
    }
}

static void DrawPlay(void)
{
    uint8_t i;
    uint8_t x;
    uint8_t y;
    char line[20];

    sprintf(line, "LV %u HP %u SAVE %c", (unsigned int)level, (unsigned int)lives,
            rescueArmed ? '+' : rescueAvailable ? '1' : '-');
    ArcadeText(2, 0, line, 1);
    for (x = WALL_LEFT; x <= WALL_RIGHT; ++x) ArcadePixel(x, WALL_TOP, 1);
    for (y = WALL_TOP; y <= FLOOR_Y; ++y) {
        ArcadePixel(WALL_LEFT, y, 1);
        ArcadePixel(WALL_RIGHT, y, 1);
    }

    for (i = 0; i < ROWS * COLS; ++i) {
        uint8_t row;
        uint8_t col;
        if (!bricks[i]) continue;
        x = (uint8_t)BrickX(i % COLS);
        y = (uint8_t)BrickY(i / COLS);
        for (row = 0; row < 5U; ++row) {
            for (col = 0; col < 12U; ++col) {
                if (row == 0U || row == 4U || col == 0U || col == 11U ||
                    (bricks[i] == 2U && row == 2U)) ArcadePixel(x + col, y + row, 1);
            }
        }
    }

    for (x = paddleX; x < paddleX + paddleWidth; ++x) {
        for (y = PADDLE_Y; y < PADDLE_Y + 3U; ++y) ArcadePixel(x, y, 1);
    }
    if (screen == SERVE) {
        DrawBall(paddleX + paddleWidth / 2U, PADDLE_Y - 2U);
        ArcadeText(34, 43, "PB15 SERVE", 1);
    }
    for (i = 0; i < BALLS; ++i) {
        if (balls[i].active) DrawBall((uint8_t)(balls[i].x / UNIT), (uint8_t)(balls[i].y / UNIT));
    }
    for (i = 0; i < DROPS; ++i) {
        if (drops[i].type && drops[i].y / UNIT <= 56U) {
            char label[2];

            label[0] = drops[i].type;
            label[1] = '\0';
            ArcadeText(drops[i].x - 2U, (uint8_t)(drops[i].y / UNIT), label, 1);
        }
    }
}

void BreakoutRender(void)
{
    char line[20];

    ArcadeClear();
    switch (screen) {
    case CHOOSE:
        ArcadeText(25, 2, "BRICK BREAKER", 1);
        ArcadeText(4, 14, "VR1 MOVE PADDLE", 1);
        ArcadeText(4, 26, "PB15 SERVE  1 SAVE", 1);
        ArcadeText(45, 41, rules[difficulty].name, 1);
        ArcadeText(2, 56, "2/8 5/PB15 GO 9 BACK", 1);
        break;
    case SERVE:
    case PLAY:
        DrawPlay();
        break;
    case PAUSE:
        ArcadeText(30, 8, "BRICK PAUSE", 1);
        ArcadeText(16, 27, "5/PB15 RESUME", 1);
        ArcadeText(16, 39, "1 RESTART", 1);
        ArcadeText(16, 51, "9 MENU", 1);
        break;
    case WON:
    case LOST:
        ArcadeText(31, 2, screen == WON ? "ALL CLEARED" : "GAME OVER", 1);
        sprintf(line, "LEVEL %u", (unsigned int)level);
        ArcadeText(12, 14, line, 1);
        sprintf(line, "SCORE %u", (unsigned int)score);
        ArcadeText(12, 26, line, 1);
        sprintf(line, "BEST %u", (unsigned int)best[difficulty]);
        ArcadeText(12, 38, line, 1);
        ArcadeText(6, 54, "5/PB15 RETRY 9 MENU", 1);
        break;
    }
    ArcadePresent();
}

void BreakoutExit(void)
{
    ArcadeIndicators(0, 0);
    ArcadeBeep(0);
}
