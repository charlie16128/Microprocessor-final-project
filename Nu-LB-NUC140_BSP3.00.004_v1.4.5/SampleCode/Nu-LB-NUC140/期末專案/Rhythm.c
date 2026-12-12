#include <stdio.h>
#include "Arcade.h"

#define BARS 8U
#define BEAT_MS 1000U
#define BAR_MS (4U * BEAT_MS)
#define COUNT_IN_MS BAR_MS
#define LANE_COUNT 3U
#define LANE_WIDTH 25U
#define TRACK_LEFT 2U
#define TRACK_RIGHT (TRACK_LEFT + LANE_COUNT * LANE_WIDTH)
#define MAX_NOTES 48U
#define INPUT_GRACE_MS 40U

typedef enum { CHOOSE, PLAY, PAUSE, RESULT } Screen;
typedef enum { PENDING, PERFECT, GREAT, GOOD, MISS } Judgment;

typedef struct {
    const char *name;
    uint8_t count;
    uint8_t perfect, great, good;
    uint8_t slots[6];
} Rules;

typedef struct {
    uint16_t time;
    uint8_t lane;
    Judgment result;
} Note;

static const Rules rules[] = {
    {"easy",   2, 70, 120, 180, {0, 4}},
    {"normal", 4, 55,  95, 145, {0, 2, 4, 6}},
    {"hard",   6, 45,  80, 120, {0, 1, 2, 4, 5, 6}}
};
static const uint8_t lanes[BARS][6] = {
    {0,1,2,1,2,0}, {1,2,0,2,1,0}, {2,1,0,1,0,2}, {0,2,1,0,2,1},
    {1,0,2,0,1,2}, {2,0,1,2,0,1}, {0,1,2,1,0,2}, {2,1,0,2,1,0}
};
static const uint16_t leadMs[] = {2400, 1800, 1300};
static const char *const speedNames[] = {"SLOW", "MID", "FAST"};
static const char *const labels[] = {"", "PERFECT", "GREAT", "GOOD", "MISS"};
static const uint16_t points[] = {0, 300, 200, 100, 0};
static uint16_t best[3];
static Note notes[MAX_NOTES];
static Screen screen;
static Judgment feedback;
static uint32_t songStart, pausedAt, feedbackAt;
static uint16_t score, nextBeat;
static uint8_t difficulty, speed, noteCount, resolved, combo, maxCombo, waitRelease;

/* 取得譜面經過的毫秒數，暫停時以暫停瞬間為準。 */
static uint32_t SongTime(uint32_t now)
{
    return (screen == PAUSE ? pausedAt : now) - songStart;
}

/* 依難度建立譜面，重設分數、Combo 與判定狀態後開始。 */
static void Start(void)
{
    const Rules *rule = &rules[difficulty];
    uint8_t bar;

    noteCount = 0;
    for (bar = 0; bar < BARS; ++bar) {
        uint8_t index;
        for (index = 0; index < rule->count; ++index) {
            Note *note = &notes[noteCount++];
            note->lane = lanes[bar][index];
            note->time = (uint16_t)(COUNT_IN_MS + bar * BAR_MS + rule->slots[index] * (BEAT_MS / 2U));
            note->result = PENDING;
        }
    }
    combo = maxCombo = resolved = 0;
    score = 0;
    nextBeat = 0;
    feedback = PENDING;
    waitRelease = 1;
    songStart = ArcadeMillis();
    screen = PLAY;
    ArcadeLEDs(0);
    ArcadeBeep(0);
    ArcadeSevenSegment(0, 1);
}

/* 設定預設難度與下落速度，進入節奏遊戲準備畫面。 */
void RhythmInit(uint32_t seed)
{
    (void)seed;
    difficulty = 1;
    speed = 1;
    screen = CHOOSE;
}

/* 保存最近一次判定，並更新 LED 與提示音。 */
static void ShowJudgment(Judgment result, uint32_t now)
{
    feedback = result;
    feedbackAt = now;
    ArcadeLEDs(result == MISS ? 4U : result == GOOD ? 2U : 1U);
    ArcadeBeep(result == MISS ? 55U : result == PERFECT ? 40U : 23U);
}

/* 依按鍵時間尋找該軌最近音符，計算判定、分數與 Combo。 */
static void Strike(uint8_t lane)
{
    const Rules *rule = &rules[difficulty];
    uint32_t now = ArcadeMillis();
    int32_t when = (int32_t)SongTime(ArcadeKeyMillis());
    uint16_t closest = rule->good + 1U;
    Note *matched = 0;
    uint8_t index;
    Judgment result;

    for (index = 0; index < noteCount; ++index) {
        Note *note = &notes[index];
        int32_t delta = when - note->time;
        uint32_t error = (uint32_t)(delta < 0 ? -delta : delta);

        if (note->lane == lane && note->result == PENDING && error < closest) {
            closest = (uint16_t)error;
            matched = note;
        }
    }

    if (!matched) {
        combo = 0;
        ShowJudgment(MISS, now);
        return;
    }

    result = closest <= rule->perfect ? PERFECT : closest <= rule->great ? GREAT : GOOD;
    matched->result = result;
    ++resolved;
    ++combo;
    if (combo > maxCombo) maxCombo = combo;
    score += points[result];
    ArcadeSevenSegment(score > 9999U ? 9999U : score, 1);
    ShowJudgment(result, now);
}

/* 處理敲擊、難度、開始及暫停操作，回傳 0 表示返回主選單。 */
uint8_t RhythmKey(uint8_t key)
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
            pausedAt = ArcadeMillis();
            screen = PAUSE;
            ArcadeLEDs(0);
            ArcadeBeep(0);
        } else if (key >= 1U && key <= LANE_COUNT && !waitRelease) {
            Strike(key - 1U);
        }
        break;
    case PAUSE:
        if (key == 9U) return 0;
        if (key == 1U) Start();
        if (key == 5U) {
            uint32_t pausedMs = ArcadeMillis() - pausedAt;
            songStart += pausedMs;
            if (feedback != PENDING) feedbackAt += pausedMs;
            waitRelease = 1;
            screen = PLAY;
        }
        break;
    case RESULT:
        if (key == 9U) return 0;
        if (key == 5U) Start();
        break;
    }
    return 1;
}

/* 更新準備速度、音符逾期判定、節拍、回饋及譜面結算。 */
void RhythmUpdate(uint16_t adc, uint8_t heldKey)
{
    uint32_t now = ArcadeMillis();
    uint32_t time = SongTime(now);
    uint8_t index;

    if (screen == CHOOSE) {
        speed = adc < 1365U ? 0U : adc < 2730U ? 1U : 2U;
    }
    if ((screen == PLAY || screen == RESULT) && feedback != PENDING && now - feedbackAt >= 250U) {
        feedback = PENDING;
        ArcadeLEDs(0);
    }
    if (screen != PLAY) return;

    if (!heldKey) waitRelease = 0;
    for (index = 0; index < noteCount; ++index) {
        Note *note = &notes[index];
        /* Give a debouncing candidate time to reach Strike with its original timestamp. */
        if (note->result == PENDING && time > note->time + rules[difficulty].good + INPUT_GRACE_MS) {
            note->result = MISS;
            ++resolved;
            combo = 0;
            ShowJudgment(MISS, now);
        }
    }

    if (resolved == noteCount) {
        screen = RESULT;
        if (score > best[difficulty]) best[difficulty] = score;
    } else if (time >= nextBeat) {
        if (feedback == PENDING || now - feedbackAt >= 60U) ArcadeBeep(16);
        nextBeat = (uint16_t)((time / BEAT_MS + 1U) * BEAT_MS);
    }
}

/* 依譜面時間繪製三軌音符、判定線、Combo 與進度。 */
static void DrawPlay(void)
{
    uint8_t i;
    uint8_t x;
    uint8_t y;
    char line[12];
    uint32_t time = SongTime(ArcadeMillis());
    uint16_t lead = leadMs[speed];

    for (i = 0; i < LANE_COUNT; ++i) {
        char number[] = "1";
        x = TRACK_LEFT + i * LANE_WIDTH;
        for (y = 3U; y <= 53U; ++y) ArcadePixel(x, y, 1);
        number[0] += i;
        ArcadeText(x + 10U, 56, number, 1);
    }
    for (y = 3U; y <= 53U; ++y) ArcadePixel(TRACK_RIGHT, y, 1);
    for (x = TRACK_LEFT; x <= TRACK_RIGHT; ++x) ArcadePixel(x, 50, 1);

    for (i = 0; i < noteCount; ++i) {
        const Note *note = &notes[i];
        int32_t delta = (int32_t)note->time - (int32_t)time;
        int row;

        if (note->result != PENDING || delta > lead || delta < -(int32_t)rules[difficulty].good) continue;
        row = 49 - (int)(delta * 45 / lead);
        for (y = 0; y < 3U; ++y) {
            if (row + y < 3 || row + y > 53) continue;
            for (x = 0; x < 11U; ++x) ArcadePixel(TRACK_LEFT + 7U + note->lane * LANE_WIDTH + x, (uint8_t)(row + y), 1);
        }
    }

    ArcadeText(83, 6, "COMBO", 1);
    sprintf(line, "%u", (unsigned int)combo);
    ArcadeText(83, 16, line, 1);
    ArcadeText(83, 31, labels[feedback], 1);
    sprintf(line, "%u/%u", (unsigned int)resolved, (unsigned int)noteCount);
    ArcadeText(83, 48, line, 1);
}

/* 依目前狀態繪製準備、遊玩、暫停或成績畫面。 */
void RhythmRender(void)
{
    char line[20];

    ArcadeClear();
    switch (screen) {
    case CHOOSE: {
        char difficultyLine[20];

        ArcadeText(46, 0, "RHYTHM", 1);
        sprintf(difficultyLine, "Difficult : %s", rules[difficulty].name);
        ArcadeText(2, 24, difficultyLine, 1);
        sprintf(line, "123 HIT VR1 %s", speedNames[speed]);
        ArcadeText(2, 36, line, 1);
        ArcadeText(2, 46, "2/8 DIFFICULTY", 1);
        ArcadeText(2, 56, "5/PB15 START 9 BACK", 1);
        break;
    }
    case PLAY:
        DrawPlay();
        break;
    case PAUSE:
        ArcadeText(28, 8, "RHYTHM PAUSE", 1);
        ArcadeText(16, 27, "5/PB15 RESUME", 1);
        ArcadeText(16, 39, "1 RESTART", 1);
        ArcadeText(16, 51, "9 MENU", 1);
        break;
    case RESULT:
        ArcadeText(28, 1, "RHYTHM RESULT", 1);
        sprintf(line, "SCORE %u  %u%%", (unsigned int)score,
                (unsigned int)((uint32_t)score * 100U / (noteCount * 300U)));
        ArcadeText(8, 13, line, 1);
        sprintf(line, "MAX COMBO %u", (unsigned int)maxCombo);
        ArcadeText(8, 26, line, 1);
        sprintf(line, "BEST %u", (unsigned int)best[difficulty]);
        ArcadeText(8, 39, line, 1);
        ArcadeText(8, 54, "5/PB15 RETRY 9 MENU", 1);
        break;
    }
    ArcadePresent();
}

/* 離開節奏遊戲時關閉 LED、蜂鳴器及七段顯示。 */
void RhythmExit(void)
{
    ArcadeLEDs(0);
    ArcadeBeep(0);
    ArcadeSevenSegment(0, 0);
}
