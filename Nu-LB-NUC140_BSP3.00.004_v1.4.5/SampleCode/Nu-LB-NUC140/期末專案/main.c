#include <string.h>
#include "NUC100Series.h"
#include "SYS_init.h"
#include "LCD.h"
#include "Scankey.h"
#include "Font5x7.h"

#define KEY_SAMPLE_MS 10U
#define KEY_STABLE_READS 3U
#define CARDS_PER_PAGE 4U

enum {
    KEY_UP = 2, KEY_LEFT = 4, KEY_SELECT = 5,
    KEY_RIGHT = 6, KEY_DOWN = 8, KEY_PAGE = 9
};

typedef struct {
    const char *line1;
    const char *line2;
    uint8_t icon[8];
} GameCard;

static const GameCard games[] = {
    {"SPACE", "SHOOTER", {0x20,0x38,0x1C,0x0F,0x0F,0x1C,0x38,0x20}},
    {"RACING", "", {0x55,0x1C,0x1C,0x55,0x70,0x70,0x55,0x00}},
    {"BRICK", "BREAKER", {0x03,0x03,0x0B,0x0B,0x81,0x81,0x83,0x03}},
    {"MAZE", "", {0x7F,0x01,0x7D,0x45,0x5D,0x11,0x7F,0x00}},
    {"RHYTHM", "", {0x60,0x60,0x3F,0x03,0x03,0x63,0x63,0x3F}},
    {"PINBALL", "", {0x7E,0x81,0x91,0xA9,0x91,0x81,0x7E,0x00}}
};

#define GAME_COUNT (sizeof(games) / sizeof(games[0]))
#define PAGE_COUNT ((GAME_COUNT + CARDS_PER_PAGE - 1U) / CARDS_PER_PAGE)

static uint8_t frame[LCD_Xmax * (LCD_Ymax / 8)];
static volatile uint32_t systemMs;

void SysTick_Handler(void)
{
    ++systemMs;
}

/* LCD.c stores vertical groups of eight pixels, least-significant bit on top. */
static void Plot(uint8_t x, uint8_t y, uint8_t on)
{
    uint8_t *column = &frame[x + (y / 8U) * LCD_Xmax];
    uint8_t mask = (uint8_t)(1U << (y % 8U));

    if (on) {
        *column |= mask;
    } else {
        *column &= (uint8_t)~mask;
    }
}

static void DrawText(uint8_t x, uint8_t y, const char *text, uint8_t on)
{
    for (; *text != '\0'; ++text, x += 6U) {
        uint8_t col;
        const unsigned char *glyph = &Font5x7[(*text - ' ') * 5];

        for (col = 0; col < 5U; ++col) {
            uint8_t row;
            for (row = 0; row < 7U; ++row) {
                if (glyph[col] & (1U << row)) {
                    Plot(x + col, y + row, on);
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
                Plot(x + col, y + row, 1U);
            }
        }
    }

    for (col = 0; col < 8U; ++col) {
        for (row = 0; row < 8U; ++row) {
            if (game->icon[col] & (1U << row)) {
                Plot(x + 4U + col, y + 5U + row, !selected);
            }
        }
    }

    DrawText(x + 15U, y + (game->line2[0] ? 2U : 6U), game->line1, !selected);
    DrawText(x + 15U, y + 10U, game->line2, !selected);
}

static void DrawMenu(uint8_t page, uint8_t selected, uint8_t showStatus)
{
    uint8_t slot;
    uint8_t x;
    char pageLabel[] = "1/2";

    memset(frame, 0, sizeof(frame));
    DrawText(31U, 4U, "MINI ARCADE", 1U);
    pageLabel[0] += page;
    DrawText(106U, 4U, pageLabel, 1U);
    for (x = 3U; x < 125U; ++x) {
        Plot(x, 12U, 1U);
    }

    for (slot = 0; slot < CARDS_PER_PAGE; ++slot) {
        uint8_t game = page * CARDS_PER_PAGE + slot;
        if (game < GAME_COUNT) {
            DrawCard(slot, &games[game], slot == selected);
        }
    }

    if (showStatus) {
        DrawText(31U, 57U, "COMING SOON", 1U);
    } else {
        DrawText(4U, 57U, "2468 MOVE 5 OK 9 PG", 1U);
    }
    draw_LCD(frame);
}

static void HandleMenuKey(uint8_t key, uint8_t *page, uint8_t *selected)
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
    case KEY_SELECT:
        DrawMenu(*page, *selected, 1U);
        return;
    case KEY_PAGE:
        *page = (*page + 1U) % PAGE_COUNT;
        next = 0U;
        break;
    default:
        return;
    }

    if (*page * CARDS_PER_PAGE + next < GAME_COUNT) {
        *selected = next;
    }
    DrawMenu(*page, *selected, 0U);
}

int32_t main(void)
{
    uint32_t lastSample = 0;
    uint8_t page = 0;
    uint8_t selected = 0;
    uint8_t candidate = 0;
    uint8_t stableKey = 0;
    uint8_t sameReads = 0;

    SYS_Init();
    init_LCD();
    OpenKeyPad();
    DrawMenu(page, selected, 0U);

    SystemCoreClockUpdate();
    SysTick_Config(SystemCoreClock / 1000U);

    for (;;) {
        uint32_t now = systemMs;
        uint8_t key;

        if (now - lastSample < KEY_SAMPLE_MS) {
            continue;
        }
        lastSample = now;
        key = ScanKey();
        if (key != candidate) {
            candidate = key;
            sameReads = 0;
        }
        if (sameReads < KEY_STABLE_READS) {
            ++sameReads;
        }
        if (sameReads == KEY_STABLE_READS && candidate != stableKey) {
            stableKey = candidate;
            HandleMenuKey(stableKey, &page, &selected);
        }
    }
}
