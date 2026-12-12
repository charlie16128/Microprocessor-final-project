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

/*
 * 取得自通電後累加的毫秒計數，供遊戲計時與週期排程使用。
 * 計數會回繞，呼叫端應以無號時間差判斷經過時間。
 */
uint32_t ArcadeMillis(void)
{
    return systemMs;
}

/*
 * 取得目前候選按鍵第一次被讀到的毫秒時間。
 * 節奏遊戲用此時間判定命中，減少防彈跳等待對判定的影響。
 */
uint32_t ArcadeKeyMillis(void)
{
    return keyCandidateSince;
}

/*
 * 依 mask 的 bit 0～3 控制 PA12～PA15 的四顆 LED。
 * 位元為 1 表示點亮；硬體採低電位亮，因此輸出時需要反相。
 */
void ArcadeLEDs(uint8_t mask)
{
    PA12 = (mask & 1U) == 0U;
    PA13 = (mask & 2U) == 0U;
    PA14 = (mask & 4U) == 0U;
    PA15 = (mask & 8U) == 0U;
}

/*
 * 設定蜂鳴器剩餘發聲時間，durationMs 的單位為毫秒。
 * 設為 0 表示停止；SysTick 負責實際輸出與倒數。
 */
void ArcadeBeep(uint16_t durationMs)
{
    buzzerMs = durationMs;
}

/*
 * 同時更新生命 LED 與七段顯示資料。
 * lives 為剩餘生命，1～3 分別點亮一至三顆 LED。
 * value 為七段要顯示的數值，例如賽車車速或打磚塊分數。
 * lives 為 0 時關閉全部生命 LED 與七段顯示。
 * 需要在沒有生命系統的遊戲顯示數字時，可直接呼叫 ArcadeSevenSegment。
 */
void ArcadeIndicators(uint8_t lives, uint16_t value)
{
    PA12 = lives < 1U;
    PA13 = lives < 2U;
    PA14 = lives < 3U;
    PA15 = 1;
    ArcadeSevenSegment(value, lives != 0U);
}

/*
 * 將 value 拆成四個十進位數字，供 SysTick 逐位掃描。
 * enabled 非 0 表示啟用顯示，0 表示關閉。
 * 超過四位時只保留末四位，呼叫端可先將分數限制為 9999。
 */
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

/*
 * 處理 PB15 的 EINT1 下降沿中斷，清除旗標並進行 40 ms 防彈跳。
 * 每次有效按下只增加事件計數，開機、確認和發球交由主迴圈處理。
 */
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

/*
 * 處理 ADC 轉換完成中斷，保存 ADC7／PA7 的 VR1 讀值。
 * 清除中斷旗標後，由主迴圈平滑讀值並啟動下一次轉換。
 */
void ADC_IRQHandler(void)
{
    if (ADC_GET_INT_FLAG(ADC, ADC_ADF_INT)) {
        adcRaw = (uint16_t)ADC_GET_CONVERSION_DATA(ADC, 7);
        ADC_CLR_INT_FLAG(ADC, ADC_ADF_INT);
    }
}

/*
 * 每 1 ms 執行一次，累加系統時間並控制蜂鳴器倒數。
 * 每 2 ms 關閉前一位七段、送出下一位數字，形成四位動態掃描。
 */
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

/*
 * 將 RAM 中的 LCD 畫面緩衝區清成空白，供下一幀重新繪圖。
 */
void ArcadeClear(void)
{
    memset(frame, 0, sizeof(frame));
}

/*
 * 將已繪製的緩衝區送至 LCD。
 * 一般模式整幀傳送；節奏模式先重設傳輸位置，由 ServiceDisplay 分批傳送。
 */
void ArcadePresent(void)
{
    if (chunkedDisplay) {
        nextDisplayColumn = 0;
    } else {
        draw_LCD(frame);
    }
}

/*
 * 節奏模式每次傳送兩欄 LCD 資料，直到整幀傳完。
 * 主迴圈可在批次間繼續讀取按鍵與處理遊戲。
 */
static void ServiceDisplay(void)
{
    if (chunkedDisplay && nextDisplayColumn < LCD_Xmax) {
        uint8_t end = nextDisplayColumn + 2U;

        draw_LCD_columns(frame, nextDisplayColumn, end);
        nextDisplayColumn = end;
    }
}

/* LCD.c stores vertical groups of eight pixels, least-significant bit on top. */
/*
 * 在畫面緩衝區設定一個像素，on 非 0 為亮、0 為暗。
 * x、y 必須在 0～127、0～63 之內；呼叫端負責座標邊界。
 * 緩衝區每個位元組保存垂直八點，最低位元對應最上方像素。
 */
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

/*
 * 從座標 x、y 繪製以空字元結尾的 ASCII 文字。
 * 使用 5×7 字型，每字前進 6 像素，on 決定字形像素明暗。
 * 呼叫端需確保文字在字型範圍內，且整段文字不超出 LCD。
 */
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

/*
 * 繪製主選單的一張卡片。
 * slot 為 0～3 的位置，game 提供圖示與兩行名稱，selected 表示是否反白。
 */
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

/*
 * 清除畫面並繪製四張遊戲卡片及操作提示。
 * selected 為目前選中的卡片編號，完成後將畫面送至 LCD。
 */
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

typedef enum { WAIT_POWER, BOOT_ANIMATION, WAIT_RELEASE, READY } StartupState;
static StartupState startupState;
static uint32_t bootStarted, bootFrameAt, releaseStarted;
static uint8_t releaseTiming, powerArmed;

/*
 * 確認 PB15 與 Keypad 都已連續放開至少 40 ms。
 * now 為目前毫秒，rawKey 為最新取樣，stableKey 為消抖後的按鍵。
 * 達成放開條件時回傳 1，仍按住或等待中回傳 0。
 */
static uint8_t StartupReleased(uint32_t now, uint8_t rawKey, uint8_t stableKey)
{
    if (PB15 == 0 || rawKey != 0U || stableKey != 0U) {
        releaseTiming = 0;
        return 0;
    }
    if (!releaseTiming) {
        releaseTiming = 1;
        releaseStarted = now;
    }
    return now - releaseStarted >= 40U;
}

/*
 * 依 elapsed 毫秒繪製開機動畫的一幀。
 * 包含逐步成形的手把、標題、進度條與 LED 跑馬燈。
 */
static void DrawBoot(uint32_t elapsed)
{
    static const uint8_t controller[12] = {
        0x3C,0x42,0x81,0x99,0xBD,0x99,0x81,0xA5,0x81,0x99,0x42,0x3C
    };
    uint8_t col, row, dx, dy;
    uint8_t columns = elapsed < 600U ? (uint8_t)(elapsed * 6U / 600U + 1U) : 6U;
    uint8_t progress = elapsed <= 600U ? 0U :
        elapsed >= 1400U ? 98U : (uint8_t)((elapsed - 600U) * 98U / 800U);

    ArcadeClear();
    for (col = 0; col < 12U; ++col) {
        if (col >= columns && col < 12U - columns) continue;
        for (row = 0; row < 8U; ++row) {
            if (!(controller[col] & (1U << row))) continue;
            for (dy = 0; dy < 2U; ++dy) {
                for (dx = 0; dx < 2U; ++dx) {
                    ArcadePixel(52U + col * 2U + dx, 8U + row * 2U + dy, 1);
                }
            }
        }
    }
    if (elapsed >= 600U) ArcadeText(31, 32, "MINI ARCADE", 1);
    for (col = 14; col <= 113U; ++col) {
        for (row = 49; row <= 55U; ++row) {
            if (col == 14U || col == 113U || row == 49U || row == 55U ||
                col <= 14U + progress) ArcadePixel(col, row, 1);
        }
    }
    ArcadeLEDs((uint8_t)(1U << ((elapsed / 200U) % 3U)));
    ArcadePresent();
}

/* Return true only after startup and a fresh release of all controls. */
/*
 * 推進待機、動畫、等待放開及可操作狀態。
 * pressed 表示 Keypad 1～9 或 PB15 的新按下事件。
 * 動畫持續 2 秒，進入主選單後等待按鍵放開，避免同次按壓誤選遊戲。
 * 回傳 1 才允許主迴圈處理選單與遊戲輸入。
 */
static uint8_t UpdateStartup(uint32_t now, uint8_t pressed,
                             uint8_t rawKey, uint8_t stableKey)
{
    switch (startupState) {
    case WAIT_POWER:
        if (pressed && powerArmed) {
            startupState = BOOT_ANIMATION;
            bootStarted = now;
            bootFrameAt = now;
            DrawBoot(0);
            LCD_SetDisplay(1);
            releaseTiming = 0;
        } else if (!powerArmed && StartupReleased(now, rawKey, stableKey)) {
            powerArmed = 1;
        }
        return 0;
    case BOOT_ANIMATION:
        if (now - bootStarted >= 2000U) {
            startupState = WAIT_RELEASE;
            releaseTiming = 0;
            ArcadeLEDs(0);
            ArcadeSevenSegment(0, 0);
            ArcadeBeep(70);
            DrawMenu(0);
        } else if (now - bootFrameAt >= 50U) {
            bootFrameAt = now;
            DrawBoot(now - bootStarted);
        }
        return 0;
    case WAIT_RELEASE:
        if (StartupReleased(now, rawKey, stableKey)) startupState = READY;
        return 0;
    case READY:
        return 1;
    }
    return 0;
}

/*
 * 依方向鍵在 2×2 卡片中移動選取位置，並重新繪製主選單。
 * selected 是選取編號的位址，移動到邊界時停在原位置。
 */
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

/*
 * 初始化生命 LED、蜂鳴器、七段、PB15 外部中斷及 VR1 ADC。
 * PB15 採下降沿觸發；ADC 使用轉換完成中斷接收 ADC7 讀值。
 * SYS_Init、LCD 與 Keypad 初始化由 main 另外呼叫。
 */
static void InitGameHardware(void)
{
    GPIO_SetMode(PA, BIT12 | BIT13 | BIT14 | BIT15, GPIO_MODE_OUTPUT);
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

/*
 * 將共用遊戲更新介面轉接到無盡賽車。
 * adc 控制車道，heldKey 傳遞目前按鍵狀態。
 */
static void UpdateRacing(uint16_t adc, uint8_t heldKey)
{
    RacingUpdate(adc, heldKey);
}

/* Indexed in the same order as the menu cards. */
static const Game playableGames[] = {
    {RacingInit, RacingKey, UpdateRacing, RacingRender, RacingExit},
    {BreakoutInit, BreakoutKey, BreakoutUpdate, BreakoutRender, BreakoutExit},
    {MazeInit, MazeKey, MazeUpdate, MazeRender, MazeExit},
    {RhythmInit, RhythmKey, RhythmUpdate, RhythmRender, RhythmExit}
};

/*
 * 程式入口，初始化硬體與 1 ms 系統時鐘，先進入 LCD 空白待機。
 * 主迴圈處理按鍵消抖、PB15 事件、開機狀態與遊戲切換。
 * 每 20 ms 更新 ADC 和遊戲，約每 50 ms 更新畫面。
 * 遊戲逾期更新最多補跑四步，節奏模式在迴圈末分批傳送 LCD。
 */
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
    uint8_t rawKey = 0;
    const Game *active = 0;

    SYS_Init();
    init_LCD_off();
    OpenKeyPad();
    InitGameHardware();
    startupState = WAIT_POWER;
    releaseTiming = 0;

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

            rawKey = key;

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

        if (!UpdateStartup(now, pb15Pressed || (keyEvent >= 1U && keyEvent <= 9U), rawKey, stableKey)) {
            lastStep = now;
            lastFrame = now;
            continue;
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
