#ifndef ARCADE_H
#define ARCADE_H

#include <stdint.h>

#define ARCADE_STEP_MS 20U

void ArcadeClear(void);
void ArcadePixel(uint8_t x, uint8_t y, uint8_t on);
void ArcadeText(uint8_t x, uint8_t y, const char *text, uint8_t on);
void ArcadePresent(void);
void ArcadeIndicators(uint8_t lives, uint16_t value);
void ArcadeSevenSegment(uint16_t value, uint8_t enabled);
void ArcadeBeep(uint16_t durationMs);

void RacingInit(uint32_t seed);
uint8_t RacingKey(uint8_t key);
void RacingUpdate(uint16_t throttle, uint8_t brake);
void RacingRender(void);
void RacingExit(void);

void MazeInit(uint32_t seed);
uint8_t MazeKey(uint8_t key);
void MazeUpdate(uint16_t adc, uint8_t heldKey);
void MazeRender(void);
void MazeExit(void);

uint32_t ArcadeMillis(void);
uint32_t ArcadeKeyMillis(void);
void ArcadeLEDs(uint8_t mask);

void BreakoutInit(uint32_t seed);
uint8_t BreakoutKey(uint8_t key);
void BreakoutConfirmButton(void);
void BreakoutUpdate(uint16_t adc, uint8_t heldKey);
void BreakoutRender(void);
void BreakoutExit(void);

void RhythmInit(uint32_t seed);
uint8_t RhythmKey(uint8_t key);
void RhythmUpdate(uint16_t adc, uint8_t heldKey);
void RhythmRender(void);
void RhythmExit(void);

#endif
