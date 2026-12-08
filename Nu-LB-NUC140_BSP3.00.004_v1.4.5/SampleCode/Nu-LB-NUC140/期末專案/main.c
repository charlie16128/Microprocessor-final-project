#include <string.h>
#include "NUC100Series.h"
#include "SYS_init.h"
#include "LCD.h"
#include "Scankey.h"
#include "Font5x7.h"
#include "MCU_init.h"
#include "Seven_Segment.h"
#include "Arcade.h"

#define KEY_SAMPLE_MS 10U
#define KEY_STABLE_READS 3U
#define CONFIRM_DEBOUNCE_MS 40U

enum {
    KEY_UP = 2, KEY_LEFT = 4, KEY_SELECT = 5,
    KEY_RIGHT = 6, KEY_DOWN = 8
};

typedef struct {
    const char *line1;
    const char *line2;
    uint8_t icon[8];
} GameCard;

static const GameCard games[] = {
    {"RACING", "", {0x55,0x1C,0x1C,0x55,0x70,0x70,0x55,0x00}},
    {"BRICK", "BREAKER", {0x03,0x03,0x0B,0x0B,0x81,0x81,0x83,0x03}},
    {"MAZE", "", {0x7F,0x01,0x7D,0x45,0x5D,0x11,0x7F,0x00}},
    {"RHYTHM", "", {0x60,0x60,0x3F,0x03,0x03,0x63,0x63,0x3F}},
};

#define GAME_COUNT (sizeof(games) / sizeof(games[0]))

static uint8_t frame[LCD_Xmax * (LCD_Ymax / 8)];
static volatile uint32_t systemMs;
static volatile uint32_t confirmButtonEvents;
static uint32_t keyCandidateSince;
static uint8_t chunkedDisplay;
static uint8_t nextDisplayColumn = LCD_Xmax;

static volatile uint16_t adcRaw;
static volatile uint16_t buzzerMs;
static volatile uint16_t segmentDigits;
static volatile uint8_t segmentEnabled;

uint32_t ArcadeMillis(void)
{
    return systemMs;
}

uint32_t ArcadeKeyMillis(void)
{
    return keyCandidateSince;
}

void ArcadeLEDs(uint8_t mask)
{
    PA12 = (mask & 1U) == 0U;
    PA13 = (mask & 2U) == 0U;
    PA14 = (mask & 4U) == 0U;
}

void ArcadeBeep(uint16_t durationMs)
{
    buzzerMs = durationMs;
}

void ArcadeIndicators(uint8_t lives, uint16_t value)
{
    PA12 = lives < 1U;
    PA13 = lives < 2U;
    PA14 = lives < 3U;
    ArcadeSevenSegment(value, lives != 0U);
}

void ArcadeSevenSegment(uint16_t value, uint8_t enabled)
{
    uint8_t digit;
    uint16_t packed = 0;

    for (digit = 0; digit < 4U; ++digit) {
        packed |= (uint16_t)((value % 10U) << (digit * 4U));
        value /= 10U;
    }
    segmentDigits = packed;
    segmentEnabled = enabled;
}

void EINT1_IRQHandler(void)
{
    static uint32_t lastPressMs = 0U - CONFIRM_DEBOUNCE_MS;
    uint32_t now = systemMs;

    if (GPIO_GET_INT_FLAG(PB, BIT15)) {
        GPIO_CLR_INT_FLAG(PB, BIT15);
        if (now - lastPressMs >= CONFIRM_DEBOUNCE_MS) {
            lastPressMs = now;
            ++confirmButtonEvents;
        }
    }
}

void ADC_IRQHandler(void)
{
    if (ADC_GET_INT_FLAG(ADC, ADC_ADF_INT)) {
        adcRaw = (uint16_t)ADC_GET_CONVERSION_DATA(ADC, 7);
        ADC_CLR_INT_FLAG(ADC, ADC_ADF_INT);
    }
}

void SysTick_Handler(void)
{
    static uint8_t digit;

    ++systemMs;
    PB11 = buzzerMs == 0U;
    if (buzzerMs) --buzzerMs;

    if ((systemMs & 1U) == 0U) {
        CloseSevenSegment();
        if (segmentEnabled) {
            ShowSevenSegment(digit, (segmentDigits >> (digit * 4U)) & 0xFU);
            digit = (digit + 1U) % 4U;
        }
    }
}

void ArcadeClear(void)
{
    memset(frame, 0, sizeof(frame));
}

void ArcadePresent(void)
{
    if (chunkedDisplay) {
        nextDisplayColumn = 0;
    } else {
        draw_LCD(frame);
    }
}

static void ServiceDisplay(void)
{
    if (chunkedDisplay && nextDisplayColumn < LCD_Xmax) {
        uint8_t end = nextDisplayColumn + 2U;

        draw_LCD_columns(frame, nextDisplayColumn, end);
        nextDisplayColumn = end;
    }
}

/* LCD.c stores vertical groups of eight pixels, least-significant bit on top. */
void ArcadePixel(uint8_t x, uint8_t y, uint8_t on)
{
    uint8_t *column = &frame[x + (y / 8U) * LCD_Xmax];
    uint8_t mask = (uint8_t)(1U << (y % 8U));

    if (on) {
        *column |= mask;
    } else {
        *column &= (uint8_t)~mask;
    }
}

void ArcadeText(uint8_t x, uint8_t y, const char *text, uint8_t on)
{
    for (; *text != '\0'; ++text, x += 6U) {
        uint8_t col;
        const unsigned char *glyph = &Font5x7[(*text - ' ') * 5];

        for (col = 0; col < 5U; ++col) {
            uint8_t row;
            for (row = 0; row < 7U; ++row) {
                if (glyph[col] & (1U << row)) {
                    ArcadePixel(x + col, y + row, on);
                }
            }
        }
    }
}

static void DrawCard(uint8_t slot, const GameCard *game, uint8_t selected)
{
    uint8_t x = 3U + (slot % 2U) * 63U;
    uint8_t y = 15U + (slot / 2U) * 21U;
    uint8_t row;
    uint8_t col;

    for (row = 0; row < 19U; ++row) {
        for (col = 0; col < 59U; ++col) {
            if (selected || row == 0U || row == 18U ||
                col == 0U || col == 58U) {
                ArcadePixel(x + col, y + row, 1U);
            }
        }
    }

    for (col = 0; col < 8U; ++col) {
        for (row = 0; row < 8U; ++row) {
            if (game->icon[col] & (1U << row)) {
                ArcadePixel(x + 4U + col, y + 5U + row, !selected);
            }
        }
    }

    ArcadeText(x + 15U, y + (game->line2[0] ? 2U : 6U), game->line1, !selected);
    ArcadeText(x + 15U, y + 10U, game->line2, !selected);
}

static void DrawMenu(uint8_t selected)
{
    uint8_t slot;
    uint8_t x;

    ArcadeClear();
    ArcadeText(31U, 4U, "MINI ARCADE", 1U);
    for (x = 3U; x < 125U; ++x) {
        ArcadePixel(x, 12U, 1U);
    }

    for (slot = 0; slot < GAME_COUNT; ++slot) {
        DrawCard(slot, &games[slot], slot == selected);
    }

    ArcadeText(13U, 57U, "2/4/6/8 5/PB15 OK", 1U);
    ArcadePresent();
}

static void HandleMenuKey(uint8_t key, uint8_t *selected)
{
    uint8_t next = *selected;

    switch (key) {
    case KEY_UP:
        if (next >= 2U) next -= 2U;
        break;
    case KEY_LEFT:
        if (next % 2U) --next;
        break;
    case KEY_RIGHT:
        if (!(next % 2U)) ++next;
        break;
    case KEY_DOWN:
        if (next < 2U) next += 2U;
        break;
    default:
        return;
    }

    *selected = next;
    DrawMenu(*selected);
}

static void InitGameHardware(void)
{
    GPIO_SetMode(PA, BIT12 | BIT13 | BIT14, GPIO_MODE_OUTPUT);
    GPIO_SetMode(PB, BIT11, GPIO_MODE_OUTPUT);
    PB11 = 1;
    OpenSevenSegment();
    ArcadeIndicators(0, 0);

    PB15 = 1;
    GPIO_SetMode(PB, BIT15, GPIO_MODE_QUASI);
    GPIO_CLR_INT_FLAG(PB, BIT15);
    NVIC_ClearPendingIRQ(EINT1_IRQn);
    GPIO_EnableEINT1(PB, 15, GPIO_INT_FALLING);
    NVIC_EnableIRQ(EINT1_IRQn);

    ADC_Open(ADC, ADC_INPUT_MODE, ADC_OPERATION_MODE, ADC_CHANNEL_MASK);
    ADC_POWER_ON(ADC);
    ADC_CLR_INT_FLAG(ADC, ADC_ADF_INT);
    ADC_EnableInt(ADC, ADC_ADF_INT);
    NVIC_EnableIRQ(ADC_IRQn);
    ADC_START_CONV(ADC);
}

typedef struct {
    void (*init)(uint32_t seed);
    uint8_t (*key)(uint8_t key);
    void (*update)(uint16_t adc, uint8_t heldKey);
    void (*render)(void);
    void (*exit)(void);
} Game;

static void UpdateRacing(uint16_t adc, uint8_t heldKey)
{
    RacingUpdate(adc, heldKey == KEY_SELECT);
}

/* Indexed in the same order as the menu cards. */
static const Game playableGames[] = {
    {RacingInit, RacingKey, UpdateRacing, RacingRender, RacingExit},
    {BreakoutInit, BreakoutKey, BreakoutUpdate, BreakoutRender, BreakoutExit},
    {MazeInit, MazeKey, MazeUpdate, MazeRender, MazeExit},
    {RhythmInit, RhythmKey, RhythmUpdate, RhythmRender, RhythmExit}
};

int32_t main(void)
{
    uint32_t seenConfirmButtonEvents = 0;
    uint32_t lastSample = 0;
    uint32_t lastFrame = 0;
    uint32_t lastStep = 0;
    uint16_t adc = 0;
    uint8_t selected = 0;
    uint8_t candidate = 0;
    uint8_t stableKey = 0;
    uint8_t sameReads = 0;
    const Game *active = 0;

    SYS_Init();
    init_LCD();
    OpenKeyPad();
    InitGameHardware();
    DrawMenu(selected);

    SystemCoreClockUpdate();
    SysTick_Config(SystemCoreClock / 1000U);

    for (;;) {
        uint32_t now = systemMs;
        uint32_t buttonEvents = confirmButtonEvents;

        uint8_t pb15Pressed = buttonEvents != seenConfirmButtonEvents;
        uint8_t keyEvent = 0;

        seenConfirmButtonEvents = buttonEvents;
        if (now - lastSample >= KEY_SAMPLE_MS) {
            uint8_t key = ScanKey();

            lastSample = now;
            if (key != candidate) {
                candidate = key;
                keyCandidateSince = now;
                sameReads = 0;
            }
            if (sameReads < KEY_STABLE_READS) {
                ++sameReads;
            }
            if (sameReads == KEY_STABLE_READS && candidate != stableKey) {
                stableKey = candidate;
                keyEvent = stableKey;
            }
        }

        if (pb15Pressed && (keyEvent == 0U || keyEvent == KEY_SELECT)) {
            keyEvent = KEY_SELECT;
        } else {
            pb15Pressed = 0;
        }

        if (keyEvent != 0U) {
            if (active) {
                if (pb15Pressed && active->init == BreakoutInit) {
                    BreakoutConfirmButton();
                } else if (!active->key(keyEvent)) {
                    active->exit();
                    active = 0;
                    chunkedDisplay = 0;
                    DrawMenu(selected);
                }
            } else if (keyEvent == KEY_SELECT) {
                active = &playableGames[selected];
                chunkedDisplay = active->init == RhythmInit;
                active->init(now);
                active->render();
                lastFrame = now;
            } else {
                HandleMenuKey(keyEvent, &selected);
            }
        }

        if (now - lastStep >= ARCADE_STEP_MS) {
            uint32_t steps = (now - lastStep) / ARCADE_STEP_MS;

            lastStep += steps * ARCADE_STEP_MS;
            adc = (uint16_t)((3U * adc + adcRaw + 2U) / 4U);
            if (!ADC_IS_BUSY(ADC)) ADC_START_CONV(ADC);
            if (active) {
                /* Allow for SPI frame transfers without unbounded catch-up. */
                if (steps > 4U) steps = 4U;
                while (steps-- != 0U) {
                    active->update(adc, stableKey);
                }
            }
        }
        if (active && now - lastFrame >= 50U &&
            (!chunkedDisplay || nextDisplayColumn == LCD_Xmax)) {
            lastFrame = now;
            active->render();
        }
        ServiceDisplay();
    }
}
