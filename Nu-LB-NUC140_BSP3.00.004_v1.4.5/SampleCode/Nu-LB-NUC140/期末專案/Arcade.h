#ifndef ARCADE_H
#define ARCADE_H

#include <stdint.h>

#define ARCADE_STEP_MS 20U

/* 清空畫面緩衝區。 */
void ArcadeClear(void);
/* 設定緩衝區的一個像素。 */
void ArcadePixel(uint8_t x, uint8_t y, uint8_t on);
/* 在緩衝區繪製 ASCII 文字。 */
void ArcadeText(uint8_t x, uint8_t y, const char *text, uint8_t on);
/* 將畫面送至 LCD 或安排分批傳送。 */
void ArcadePresent(void);
/* 依生命數控制 LED，並更新七段顯示值。 */
void ArcadeIndicators(uint8_t lives, uint16_t value);
/* 設定七段數值與顯示開關。 */
void ArcadeSevenSegment(uint16_t value, uint8_t enabled);
/* 設定蜂鳴器發聲毫秒數，0 表示停止。 */
void ArcadeBeep(uint16_t durationMs);

/* 設定隨機種子與預設難度，進入賽車準備畫面。 */
void RacingInit(uint32_t seed);
/* 處理難度、暫停與重玩按鍵，回傳 0 表示返回主選單。 */
uint8_t RacingKey(uint8_t key);
/* 每個遊戲步進依 VR1 選車道，更新車速、障礙、碰撞與勝負。 */
void RacingUpdate(uint16_t adc, uint8_t heldKey);
/* 依目前狀態繪製準備、遊玩、暫停或結算畫面。 */
void RacingRender(void);
/* 離開賽車時停止音效，關閉護盾 LED 與七段顯示。 */
void RacingExit(void);

/* 設定隨機種子與預設難度，進入迷宮準備畫面。 */
void MazeInit(uint32_t seed);
/* 處理移動、難度、暫停及重玩，回傳 0 表示返回主選單。 */
uint8_t MazeKey(uint8_t key);
/* 每個遊戲步進更新視窗、倒數、連續移動及通關判斷。 */
void MazeUpdate(uint16_t adc, uint8_t heldKey);
/* 依目前狀態繪製準備、迷宮、暫停或結算畫面。 */
void MazeRender(void);
/* 離開迷宮時停止蜂鳴器並關閉七段倒數顯示。 */
void MazeExit(void);

/* 取得系統毫秒時間。 */
uint32_t ArcadeMillis(void);
/* 取得候選按鍵第一次讀到的時間。 */
uint32_t ArcadeKeyMillis(void);
/* 以四個低位元分別控制 PA12～PA15 四顆 LED。 */
void ArcadeLEDs(uint8_t mask);

/* 設定預設難度和擋板輸入值，進入打磚塊準備畫面。 */
void BreakoutInit(uint32_t seed);
/* 處理難度、救球、暫停及重玩，回傳 0 表示返回主選單。 */
uint8_t BreakoutKey(uint8_t key);
/* 處理 PB15 確認，待發球時發球，其餘畫面執行確認操作。 */
void BreakoutConfirmButton(void);
/* 更新擋板、球、道具及救球，判斷扣命、升關與結算。 */
void BreakoutUpdate(uint16_t adc, uint8_t heldKey);
/* 依目前狀態繪製準備、遊玩、暫停或結算畫面。 */
void BreakoutRender(void);
/* 離開打磚塊時關閉生命 LED、七段顯示與蜂鳴器。 */
void BreakoutExit(void);

/* 設定預設難度與下落速度，進入節奏遊戲準備畫面。 */
void RhythmInit(uint32_t seed);
/* 處理敲擊、難度、開始及暫停操作，回傳 0 表示返回主選單。 */
uint8_t RhythmKey(uint8_t key);
/* 更新準備速度、音符逾期判定、節拍、回饋及譜面結算。 */
void RhythmUpdate(uint16_t adc, uint8_t heldKey);
/* 依目前狀態繪製準備、遊玩、暫停或成績畫面。 */
void RhythmRender(void);
/* 離開節奏遊戲時關閉 LED、蜂鳴器及七段顯示。 */
void RhythmExit(void);

#endif
