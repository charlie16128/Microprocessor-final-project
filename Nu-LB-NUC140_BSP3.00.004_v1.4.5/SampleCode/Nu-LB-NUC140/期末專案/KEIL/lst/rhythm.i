#line 1 "..\\Rhythm.c"
#line 1 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\stdio.h"
 
 
 





 






 







 




  
 








#line 47 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\stdio.h"


  



    typedef unsigned int size_t;    









 
 

 



    typedef struct __va_list __va_list;






   




 




typedef struct __fpos_t_struct {
    unsigned __int64 __pos;
    



 
    struct {
        unsigned int __state1, __state2;
    } __mbstate;
} fpos_t;
   


 


   

 

typedef struct __FILE FILE;
   






 

#line 136 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\stdio.h"


extern FILE __stdin, __stdout, __stderr;
extern FILE *__aeabi_stdin, *__aeabi_stdout, *__aeabi_stderr;

#line 166 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\stdio.h"
    

    

    





     



   


 


   


 

   



 

   


 




   


 





    


 






extern __declspec(__nothrow) int remove(const char *  ) __attribute__((__nonnull__(1)));
   





 
extern __declspec(__nothrow) int rename(const char *  , const char *  ) __attribute__((__nonnull__(1,2)));
   








 
extern __declspec(__nothrow) FILE *tmpfile(void);
   




 
extern __declspec(__nothrow) char *tmpnam(char *  );
   











 

extern __declspec(__nothrow) int fclose(FILE *  ) __attribute__((__nonnull__(1)));
   







 
extern __declspec(__nothrow) int fflush(FILE *  );
   







 
extern __declspec(__nothrow) FILE *fopen(const char * __restrict  ,
                           const char * __restrict  ) __attribute__((__nonnull__(1,2)));
   








































 
extern __declspec(__nothrow) FILE *freopen(const char * __restrict  ,
                    const char * __restrict  ,
                    FILE * __restrict  ) __attribute__((__nonnull__(2,3)));
   








 
extern __declspec(__nothrow) void setbuf(FILE * __restrict  ,
                    char * __restrict  ) __attribute__((__nonnull__(1)));
   




 
extern __declspec(__nothrow) int setvbuf(FILE * __restrict  ,
                   char * __restrict  ,
                   int  , size_t  ) __attribute__((__nonnull__(1)));
   















 
#pragma __printf_args
extern __declspec(__nothrow) int fprintf(FILE * __restrict  ,
                    const char * __restrict  , ...) __attribute__((__nonnull__(1,2)));
   


















 
#pragma __printf_args
extern __declspec(__nothrow) int _fprintf(FILE * __restrict  ,
                     const char * __restrict  , ...) __attribute__((__nonnull__(1,2)));
   



 
#pragma __printf_args
extern __declspec(__nothrow) int printf(const char * __restrict  , ...) __attribute__((__nonnull__(1)));
   




 
#pragma __printf_args
extern __declspec(__nothrow) int _printf(const char * __restrict  , ...) __attribute__((__nonnull__(1)));
   



 
#pragma __printf_args
extern __declspec(__nothrow) int sprintf(char * __restrict  , const char * __restrict  , ...) __attribute__((__nonnull__(1,2)));
   






 
#pragma __printf_args
extern __declspec(__nothrow) int _sprintf(char * __restrict  , const char * __restrict  , ...) __attribute__((__nonnull__(1,2)));
   



 

#pragma __printf_args
extern __declspec(__nothrow) int __ARM_snprintf(char * __restrict  , size_t  ,
                     const char * __restrict  , ...) __attribute__((__nonnull__(3)));


#pragma __printf_args
extern __declspec(__nothrow) int snprintf(char * __restrict  , size_t  ,
                     const char * __restrict  , ...) __attribute__((__nonnull__(3)));
   















 

#pragma __printf_args
extern __declspec(__nothrow) int _snprintf(char * __restrict  , size_t  ,
                      const char * __restrict  , ...) __attribute__((__nonnull__(3)));
   



 
#pragma __scanf_args
extern __declspec(__nothrow) int fscanf(FILE * __restrict  ,
                    const char * __restrict  , ...) __attribute__((__nonnull__(1,2)));
   






























 
#pragma __scanf_args
extern __declspec(__nothrow) int _fscanf(FILE * __restrict  ,
                     const char * __restrict  , ...) __attribute__((__nonnull__(1,2)));
   



 
#pragma __scanf_args
extern __declspec(__nothrow) int scanf(const char * __restrict  , ...) __attribute__((__nonnull__(1)));
   






 
#pragma __scanf_args
extern __declspec(__nothrow) int _scanf(const char * __restrict  , ...) __attribute__((__nonnull__(1)));
   



 
#pragma __scanf_args
extern __declspec(__nothrow) int sscanf(const char * __restrict  ,
                    const char * __restrict  , ...) __attribute__((__nonnull__(1,2)));
   








 
#pragma __scanf_args
extern __declspec(__nothrow) int _sscanf(const char * __restrict  ,
                     const char * __restrict  , ...) __attribute__((__nonnull__(1,2)));
   



 

 
extern __declspec(__nothrow) int vfscanf(FILE * __restrict  , const char * __restrict  , __va_list) __attribute__((__nonnull__(1,2)));
extern __declspec(__nothrow) int vscanf(const char * __restrict  , __va_list) __attribute__((__nonnull__(1)));
extern __declspec(__nothrow) int vsscanf(const char * __restrict  , const char * __restrict  , __va_list) __attribute__((__nonnull__(1,2)));

extern __declspec(__nothrow) int _vfscanf(FILE * __restrict  , const char * __restrict  , __va_list) __attribute__((__nonnull__(1,2)));
extern __declspec(__nothrow) int _vscanf(const char * __restrict  , __va_list) __attribute__((__nonnull__(1)));
extern __declspec(__nothrow) int _vsscanf(const char * __restrict  , const char * __restrict  , __va_list) __attribute__((__nonnull__(1,2)));
extern __declspec(__nothrow) int __ARM_vsscanf(const char * __restrict  , const char * __restrict  , __va_list) __attribute__((__nonnull__(1,2)));

extern __declspec(__nothrow) int vprintf(const char * __restrict  , __va_list  ) __attribute__((__nonnull__(1)));
   





 
extern __declspec(__nothrow) int _vprintf(const char * __restrict  , __va_list  ) __attribute__((__nonnull__(1)));
   



 
extern __declspec(__nothrow) int vfprintf(FILE * __restrict  ,
                    const char * __restrict  , __va_list  ) __attribute__((__nonnull__(1,2)));
   






 
extern __declspec(__nothrow) int vsprintf(char * __restrict  ,
                     const char * __restrict  , __va_list  ) __attribute__((__nonnull__(1,2)));
   






 
extern __declspec(__nothrow) int __ARM_vsnprintf(char * __restrict  , size_t  ,
                     const char * __restrict  , __va_list  ) __attribute__((__nonnull__(3)));

extern __declspec(__nothrow) int vsnprintf(char * __restrict  , size_t  ,
                     const char * __restrict  , __va_list  ) __attribute__((__nonnull__(3)));
   







 

extern __declspec(__nothrow) int _vsprintf(char * __restrict  ,
                      const char * __restrict  , __va_list  ) __attribute__((__nonnull__(1,2)));
   



 
extern __declspec(__nothrow) int _vfprintf(FILE * __restrict  ,
                     const char * __restrict  , __va_list  ) __attribute__((__nonnull__(1,2)));
   



 
extern __declspec(__nothrow) int _vsnprintf(char * __restrict  , size_t  ,
                      const char * __restrict  , __va_list  ) __attribute__((__nonnull__(3)));
   



 

#pragma __printf_args
extern __declspec(__nothrow) int asprintf(char **  , const char * __restrict  , ...) __attribute__((__nonnull__(2)));
extern __declspec(__nothrow) int vasprintf(char **  , const char * __restrict  , __va_list  ) __attribute__((__nonnull__(2)));

#pragma __printf_args
extern __declspec(__nothrow) int __ARM_asprintf(char **  , const char * __restrict  , ...) __attribute__((__nonnull__(2)));
extern __declspec(__nothrow) int __ARM_vasprintf(char **  , const char * __restrict  , __va_list  ) __attribute__((__nonnull__(2)));
   








 

extern __declspec(__nothrow) int fgetc(FILE *  ) __attribute__((__nonnull__(1)));
   







 
extern __declspec(__nothrow) char *fgets(char * __restrict  , int  ,
                    FILE * __restrict  ) __attribute__((__nonnull__(1,3)));
   










 
extern __declspec(__nothrow) int fputc(int  , FILE *  ) __attribute__((__nonnull__(2)));
   







 
extern __declspec(__nothrow) int fputs(const char * __restrict  , FILE * __restrict  ) __attribute__((__nonnull__(1,2)));
   




 
extern __declspec(__nothrow) int getc(FILE *  ) __attribute__((__nonnull__(1)));
   







 




    extern __declspec(__nothrow) int (getchar)(void);

   





 
extern __declspec(__nothrow) char *gets(char *  ) __attribute__((__nonnull__(1)));
   









 
extern __declspec(__nothrow) int putc(int  , FILE *  ) __attribute__((__nonnull__(2)));
   





 




    extern __declspec(__nothrow) int (putchar)(int  );

   



 
extern __declspec(__nothrow) int puts(const char *  ) __attribute__((__nonnull__(1)));
   





 
extern __declspec(__nothrow) int ungetc(int  , FILE *  ) __attribute__((__nonnull__(2)));
   






















 

extern __declspec(__nothrow) size_t fread(void * __restrict  ,
                    size_t  , size_t  , FILE * __restrict  ) __attribute__((__nonnull__(1,4)));
   











 

extern __declspec(__nothrow) size_t __fread_bytes_avail(void * __restrict  ,
                    size_t  , FILE * __restrict  ) __attribute__((__nonnull__(1,3)));
   











 

extern __declspec(__nothrow) size_t fwrite(const void * __restrict  ,
                    size_t  , size_t  , FILE * __restrict  ) __attribute__((__nonnull__(1,4)));
   







 

extern __declspec(__nothrow) int fgetpos(FILE * __restrict  , fpos_t * __restrict  ) __attribute__((__nonnull__(1,2)));
   








 
extern __declspec(__nothrow) int fseek(FILE *  , long int  , int  ) __attribute__((__nonnull__(1)));
   














 
extern __declspec(__nothrow) int fsetpos(FILE * __restrict  , const fpos_t * __restrict  ) __attribute__((__nonnull__(1,2)));
   










 
extern __declspec(__nothrow) long int ftell(FILE *  ) __attribute__((__nonnull__(1)));
   











 
extern __declspec(__nothrow) void rewind(FILE *  ) __attribute__((__nonnull__(1)));
   





 

extern __declspec(__nothrow) void clearerr(FILE *  ) __attribute__((__nonnull__(1)));
   




 

extern __declspec(__nothrow) int feof(FILE *  ) __attribute__((__nonnull__(1)));
   


 
extern __declspec(__nothrow) int ferror(FILE *  ) __attribute__((__nonnull__(1)));
   


 
extern __declspec(__nothrow) void perror(const char *  );
   









 

extern __declspec(__nothrow) int _fisatty(FILE *   ) __attribute__((__nonnull__(1)));
    
 

extern __declspec(__nothrow) void __use_no_semihosting_swi(void);
extern __declspec(__nothrow) void __use_no_semihosting(void);
    





 











#line 1021 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\stdio.h"



 

#line 2 "..\\Rhythm.c"
#line 1 "..\\Arcade.h"



#line 1 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\stdint.h"
 
 





 









     
#line 27 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\stdint.h"
     











#line 46 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\stdint.h"





 

     

     
typedef   signed          char int8_t;
typedef   signed short     int int16_t;
typedef   signed           int int32_t;
typedef   signed       __int64 int64_t;

     
typedef unsigned          char uint8_t;
typedef unsigned short     int uint16_t;
typedef unsigned           int uint32_t;
typedef unsigned       __int64 uint64_t;

     

     
     
typedef   signed          char int_least8_t;
typedef   signed short     int int_least16_t;
typedef   signed           int int_least32_t;
typedef   signed       __int64 int_least64_t;

     
typedef unsigned          char uint_least8_t;
typedef unsigned short     int uint_least16_t;
typedef unsigned           int uint_least32_t;
typedef unsigned       __int64 uint_least64_t;

     

     
typedef   signed           int int_fast8_t;
typedef   signed           int int_fast16_t;
typedef   signed           int int_fast32_t;
typedef   signed       __int64 int_fast64_t;

     
typedef unsigned           int uint_fast8_t;
typedef unsigned           int uint_fast16_t;
typedef unsigned           int uint_fast32_t;
typedef unsigned       __int64 uint_fast64_t;

     




typedef   signed           int intptr_t;
typedef unsigned           int uintptr_t;


     
typedef   signed     long long intmax_t;
typedef unsigned     long long uintmax_t;




     

     





     





     





     

     





     





     





     

     





     





     





     

     






     






     






     

     


     


     


     

     
#line 216 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\stdint.h"

     



     






     
    
 



#line 241 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\stdint.h"

     







     










     











#line 305 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\stdint.h"






 
#line 5 "..\\Arcade.h"



 
void ArcadeClear(void);
 
void ArcadePixel(uint8_t x, uint8_t y, uint8_t on);
 
void ArcadeText(uint8_t x, uint8_t y, const char *text, uint8_t on);
 
void ArcadePresent(void);
 
void ArcadeIndicators(uint8_t lives, uint16_t value);
 
void ArcadeSevenSegment(uint16_t value, uint8_t enabled);
 
void ArcadeBeep(uint16_t durationMs);

 
void RacingInit(uint32_t seed);
 
uint8_t RacingKey(uint8_t key);
 
void RacingUpdate(uint16_t adc, uint8_t heldKey);
 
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

#line 3 "..\\Rhythm.c"

#line 14 "..\\Rhythm.c"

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
static const uint8_t lanes[8U][6] = {
    {0,1,2,1,2,0}, {1,2,0,2,1,0}, {2,1,0,1,0,2}, {0,2,1,0,2,1},
    {1,0,2,0,1,2}, {2,0,1,2,0,1}, {0,1,2,1,0,2}, {2,1,0,2,1,0}
};
static const uint16_t leadMs[] = {2400, 1800, 1300};
static const char *const speedNames[] = {"SLOW", "MID", "FAST"};
static const char *const labels[] = {"", "PERFECT", "GREAT", "GOOD", "MISS"};
static const uint16_t points[] = {0, 300, 200, 100, 0};
static uint16_t best[3];
static Note notes[48U];
static Screen screen;
static Judgment feedback;
static uint32_t songStart, pausedAt, feedbackAt;
static uint16_t score, nextBeat;
static uint8_t difficulty, speed, noteCount, resolved, combo, maxCombo, waitRelease;

 
static uint32_t SongTime(uint32_t now)
{
    return (screen == PAUSE ? pausedAt : now) - songStart;
}

 
static void Start(void)
{
    const Rules *rule = &rules[difficulty];
    uint8_t bar;

    noteCount = 0;
    for (bar = 0; bar < 8U; ++bar) {
        uint8_t index;
        for (index = 0; index < rule->count; ++index) {
            Note *note = &notes[noteCount++];
            note->lane = lanes[bar][index];
            note->time = (uint16_t)((4U * 1000U) + bar * (4U * 1000U) + rule->slots[index] * (1000U / 2U));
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

 
void RhythmInit(uint32_t seed)
{
    (void)seed;
    difficulty = 1;
    speed = 1;
    screen = CHOOSE;
}

 
static void ShowJudgment(Judgment result, uint32_t now)
{
    feedback = result;
    feedbackAt = now;
    ArcadeLEDs(result == MISS ? 4U : result == GOOD ? 2U : 1U);
    ArcadeBeep(result == MISS ? 55U : result == PERFECT ? 40U : 23U);
}

 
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
        } else if (key >= 1U && key <= 3U && !waitRelease) {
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
         
        if (note->result == PENDING && time > note->time + rules[difficulty].good + 40U) {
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
        nextBeat = (uint16_t)((time / 1000U + 1U) * 1000U);
    }
}

 
static void DrawPlay(void)
{
    uint8_t i;
    uint8_t x;
    uint8_t y;
    char line[12];
    uint32_t time = SongTime(ArcadeMillis());
    uint16_t lead = leadMs[speed];

    for (i = 0; i < 3U; ++i) {
        char number[] = "1";
        x = 2U + i * 25U;
        for (y = 3U; y <= 53U; ++y) ArcadePixel(x, y, 1);
        number[0] += i;
        ArcadeText(x + 10U, 56, number, 1);
    }
    for (y = 3U; y <= 53U; ++y) ArcadePixel((2U + 3U * 25U), y, 1);
    for (x = 2U; x <= (2U + 3U * 25U); ++x) ArcadePixel(x, 50, 1);

    for (i = 0; i < noteCount; ++i) {
        const Note *note = &notes[i];
        int32_t delta = (int32_t)note->time - (int32_t)time;
        int row;

        if (note->result != PENDING || delta > lead || delta < -(int32_t)rules[difficulty].good) continue;
        row = 49 - (int)(delta * 45 / lead);
        for (y = 0; y < 3U; ++y) {
            if (row + y < 3 || row + y > 53) continue;
            for (x = 0; x < 11U; ++x) ArcadePixel(2U + 7U + note->lane * 25U + x, (uint8_t)(row + y), 1);
        }
    }

    ArcadeText(83, 6, "COMBO", 1);
    sprintf(line, "%u", (unsigned int)combo);
    ArcadeText(83, 16, line, 1);
    ArcadeText(83, 31, labels[feedback], 1);
    sprintf(line, "%u/%u", (unsigned int)resolved, (unsigned int)noteCount);
    ArcadeText(83, 48, line, 1);
}

 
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

 
void RhythmExit(void)
{
    ArcadeLEDs(0);
    ArcadeBeep(0);
    ArcadeSevenSegment(0, 0);
}
