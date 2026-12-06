#include "NUC100Series.h"
#include "SYS_init.h"
#include "LCD.h"
#include "Scankey.h"

#define GAMES_PER_PAGE  3U
#define KEY_SAMPLE_MS   10U
#define KEY_STABLE_READS 3U

enum {
    KEY_UP = 2,
    KEY_DOWN = 8
};

/* Fixed-width labels overwrite the previous page without clearing the LCD. */
static char gameNames[][15] = {
    "Racing        ",
    "Space Shooter ",
    "Maze Escape   ",
    "Rhythm        ",
    "Pinball       ",
    "Brick Breaker "
};

#define GAME_COUNT (sizeof(gameNames) / sizeof(gameNames[0]))

static volatile uint32_t systemMs;

void SysTick_Handler(void)
{
    ++systemMs;
}

static void DrawGameList(uint8_t selected)
{
    uint8_t first = (selected / GAMES_PER_PAGE) * GAMES_PER_PAGE;
    uint8_t row;
    char pageLabel[] = "1/2";

    for (row = 0; row < GAMES_PER_PAGE; ++row) {
        uint8_t game = first + row;
        int16_t y = 24 + row * 8;

        printC_5x7(8, y, game == selected ? '>' : ' ');
        printS_5x7(20, y, gameNames[game]);
    }

    pageLabel[0] = (char)('1' + first / GAMES_PER_PAGE);
    printS_5x7(104, 56, pageLabel);
}

int32_t main(void)
{
    uint32_t lastSample = 0;
    uint8_t selected = 0;
    uint8_t candidate = 0;
    uint8_t stableKey = 0;
    uint8_t sameReads = 0;

    SYS_Init();
    init_LCD();
    clear_LCD();
    OpenKeyPad();

    printS(20, 0, "MINI ARCADE");
    printS_5x7(4, 56, "2 UP  8 DOWN");
    DrawGameList(selected);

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
        if (sameReads < KEY_STABLE_READS || candidate == stableKey) {
            continue;
        }

        stableKey = candidate;
        if (stableKey == KEY_UP) {
            selected = selected == 0 ? GAME_COUNT - 1U : selected - 1U;
        } else if (stableKey == KEY_DOWN) {
            selected = (selected + 1U) % GAME_COUNT;
        } else {
            continue;
        }
        DrawGameList(selected);
    }
}
