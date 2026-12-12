#line 1 "..\\Breakout.c"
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



 

#line 2 "..\\Breakout.c"
#line 1 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\string.h"
 
 
 
 




 








 












#line 38 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\string.h"


  



    typedef unsigned int size_t;    
#line 54 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\string.h"




extern __declspec(__nothrow) void *memcpy(void * __restrict  ,
                    const void * __restrict  , size_t  ) __attribute__((__nonnull__(1,2)));
   




 
extern __declspec(__nothrow) void *memmove(void *  ,
                    const void *  , size_t  ) __attribute__((__nonnull__(1,2)));
   







 
extern __declspec(__nothrow) char *strcpy(char * __restrict  , const char * __restrict  ) __attribute__((__nonnull__(1,2)));
   




 
extern __declspec(__nothrow) char *strncpy(char * __restrict  , const char * __restrict  , size_t  ) __attribute__((__nonnull__(1,2)));
   





 

extern __declspec(__nothrow) char *strcat(char * __restrict  , const char * __restrict  ) __attribute__((__nonnull__(1,2)));
   




 
extern __declspec(__nothrow) char *strncat(char * __restrict  , const char * __restrict  , size_t  ) __attribute__((__nonnull__(1,2)));
   






 






 

extern __declspec(__nothrow) int memcmp(const void *  , const void *  , size_t  ) __attribute__((__nonnull__(1,2)));
   





 
extern __declspec(__nothrow) int strcmp(const char *  , const char *  ) __attribute__((__nonnull__(1,2)));
   




 
extern __declspec(__nothrow) int strncmp(const char *  , const char *  , size_t  ) __attribute__((__nonnull__(1,2)));
   






 
extern __declspec(__nothrow) int strcasecmp(const char *  , const char *  ) __attribute__((__nonnull__(1,2)));
   





 
extern __declspec(__nothrow) int strncasecmp(const char *  , const char *  , size_t  ) __attribute__((__nonnull__(1,2)));
   






 
extern __declspec(__nothrow) int strcoll(const char *  , const char *  ) __attribute__((__nonnull__(1,2)));
   







 

extern __declspec(__nothrow) size_t strxfrm(char * __restrict  , const char * __restrict  , size_t  ) __attribute__((__nonnull__(2)));
   













 


#line 193 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\string.h"
extern __declspec(__nothrow) void *memchr(const void *  , int  , size_t  ) __attribute__((__nonnull__(1)));

   





 

#line 209 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\string.h"
extern __declspec(__nothrow) char *strchr(const char *  , int  ) __attribute__((__nonnull__(1)));

   




 

extern __declspec(__nothrow) size_t strcspn(const char *  , const char *  ) __attribute__((__nonnull__(1,2)));
   




 

#line 232 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\string.h"
extern __declspec(__nothrow) char *strpbrk(const char *  , const char *  ) __attribute__((__nonnull__(1,2)));

   




 

#line 247 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\string.h"
extern __declspec(__nothrow) char *strrchr(const char *  , int  ) __attribute__((__nonnull__(1)));

   





 

extern __declspec(__nothrow) size_t strspn(const char *  , const char *  ) __attribute__((__nonnull__(1,2)));
   



 

#line 270 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\string.h"
extern __declspec(__nothrow) char *strstr(const char *  , const char *  ) __attribute__((__nonnull__(1,2)));

   





 

extern __declspec(__nothrow) char *strtok(char * __restrict  , const char * __restrict  ) __attribute__((__nonnull__(2)));
extern __declspec(__nothrow) char *_strtok_r(char *  , const char *  , char **  ) __attribute__((__nonnull__(2,3)));

extern __declspec(__nothrow) char *strtok_r(char *  , const char *  , char **  ) __attribute__((__nonnull__(2,3)));

   

































 

extern __declspec(__nothrow) void *memset(void *  , int  , size_t  ) __attribute__((__nonnull__(1)));
   



 
extern __declspec(__nothrow) char *strerror(int  );
   





 
extern __declspec(__nothrow) size_t strlen(const char *  ) __attribute__((__nonnull__(1)));
   



 

extern __declspec(__nothrow) size_t strlcpy(char *  , const char *  , size_t  ) __attribute__((__nonnull__(1,2)));
   
















 

extern __declspec(__nothrow) size_t strlcat(char *  , const char *  , size_t  ) __attribute__((__nonnull__(1,2)));
   






















 

extern __declspec(__nothrow) void _membitcpybl(void *  , const void *  , int  , int  , size_t  ) __attribute__((__nonnull__(1,2)));
extern __declspec(__nothrow) void _membitcpybb(void *  , const void *  , int  , int  , size_t  ) __attribute__((__nonnull__(1,2)));
extern __declspec(__nothrow) void _membitcpyhl(void *  , const void *  , int  , int  , size_t  ) __attribute__((__nonnull__(1,2)));
extern __declspec(__nothrow) void _membitcpyhb(void *  , const void *  , int  , int  , size_t  ) __attribute__((__nonnull__(1,2)));
extern __declspec(__nothrow) void _membitcpywl(void *  , const void *  , int  , int  , size_t  ) __attribute__((__nonnull__(1,2)));
extern __declspec(__nothrow) void _membitcpywb(void *  , const void *  , int  , int  , size_t  ) __attribute__((__nonnull__(1,2)));
extern __declspec(__nothrow) void _membitmovebl(void *  , const void *  , int  , int  , size_t  ) __attribute__((__nonnull__(1,2)));
extern __declspec(__nothrow) void _membitmovebb(void *  , const void *  , int  , int  , size_t  ) __attribute__((__nonnull__(1,2)));
extern __declspec(__nothrow) void _membitmovehl(void *  , const void *  , int  , int  , size_t  ) __attribute__((__nonnull__(1,2)));
extern __declspec(__nothrow) void _membitmovehb(void *  , const void *  , int  , int  , size_t  ) __attribute__((__nonnull__(1,2)));
extern __declspec(__nothrow) void _membitmovewl(void *  , const void *  , int  , int  , size_t  ) __attribute__((__nonnull__(1,2)));
extern __declspec(__nothrow) void _membitmovewb(void *  , const void *  , int  , int  , size_t  ) __attribute__((__nonnull__(1,2)));
    














































 







#line 502 "C:\\Users\\ctugm\\AppData\\Local\\Keil_v5\\ARM\\ARM_Compiler_5.06u7\\Bin\\..\\include\\string.h"



 

#line 3 "..\\Breakout.c"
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

#line 4 "..\\Breakout.c"

#line 18 "..\\Breakout.c"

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
    {"easy", 3, 32, 54}, {"normal", 3, 26, 68}, {"hard", 2, 22, 81}
};
 
static const char layouts[3][4U][8U + 1U] = {
    {"111W1111", "11111111", "11111111", "........"},
    {"2.2.W.1.", ".2.2.1.M", "1.1.1.1.", ".1.1.1.1"},
    {"11W22M11", ".122221.", "..1221..", "...11..."}
};

static Ball balls[3U];
static Drop drops[2U];
static uint8_t bricks[4U * 8U];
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
    paddleX = (uint8_t)(2 + 1U +
        (uint32_t)pot * (125 - 2 - 1U - paddleWidth) / 4095U);
}

 
static void SetDirection(Ball *ball, int band)
{
    static const uint8_t horizontal[] = {0U, 38U, 67U, 81U};
    static const uint8_t vertical[] = {100U, 92U, 74U, 58U};
    uint8_t index = (uint8_t)(band < 0 ? -band : band);
    int32_t step = (int32_t)ball->speed * 256 * 20U / 1000;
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
    for (row = 0; row < 4U; ++row) {
        for (col = 0; col < 8U; ++col) {
            char cell = layouts[level - 1U][row][col];
            uint8_t hp = cell == '.' ? 0U : cell == '2' ? 2U : 1U;
            bricks[row * 8U + col] = hp;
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
    ball->x = (paddleX + paddleWidth / 2U) * 256;
    ball->y = (57 - 2) * 256;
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

    for (row = 0; row < 4U; ++row) {
        int by = BrickY(row);
        if (y < (by - 1) * 256 || y > (by + 5) * 256) continue;
        for (col = 0; col < 8U; ++col) {
            int bx = BrickX(col);
            uint8_t index = row * 8U + col;
            if (bricks[index] && x >= (bx - 1) * 256 && x <= (bx + 12) * 256) {
                return index;
            }
        }
    }
    return -1;
}

 
static void DropItem(uint8_t col, uint8_t row, char type)
{
    uint8_t i;
    for (i = 0; i < 2U; ++i) {
        if (drops[i].type == 0) {
            drops[i].type = type;
            drops[i].x = (uint8_t)(BrickX(col) + 6);
            drops[i].y = (uint16_t)((BrickY(row) + 5) * 256);
            break;
        }
    }
}

 
static void HitBrick(Ball *ball, uint8_t index)
{
    uint8_t row = index / 8U;
    uint8_t col = index % 8U;
    char cell = layouts[level - 1U][row][col];

    ArcadeBeep(20);
    if (--bricks[index]) return;

    --bricksLeft;
    score += cell == '2' ? 200U : 100U;
    if (cell == 'W' || cell == 'M') DropItem(col, row, cell);
    if (ball->speed < 108U) {
        uint8_t speed = ball->speed + 1U;
        if (speed > 108U) speed = 108U;
        ball->vx = (int16_t)((int32_t)ball->vx * speed / ball->speed);
        ball->vy = (int16_t)((int32_t)ball->vy * speed / ball->speed);
        ball->speed = speed;
    }
}

 
static void MoveBall(Ball *ball)
{
    uint8_t sub;
     
    const uint8_t steps = (108U * 20U + 999U) / 1000U;

    for (sub = 0; sub < steps; ++sub) {
        int32_t x = ball->x + ball->vx / steps;
        int32_t y = ball->y + ball->vy / steps;
        int sideBrick = -1;
        int brick;

        if (x < (2 + 2) * 256 || x > (125 - 2) * 256) {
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

        if (y < (10 + 2) * 256) {
            ball->vy = -ball->vy;
            continue;
        }

        brick = BrickAt(ball->x, y);
        if (brick >= 0) {
            ball->vy = -ball->vy;
            if (brick != sideBrick) HitBrick(ball, (uint8_t)brick);
            continue;
        }
        if (ball->vy > 0 && ball->y + 256 <= 57 * 256 &&
            y + 256 >= 57 * 256 &&
            ball->x + 256 >= paddleX * 256 &&
            ball->x - 256 <= (paddleX + paddleWidth - 1) * 256) {
            int32_t offset = ball->x / 256 - ((int)paddleX + paddleWidth / 2);
            int32_t band = offset * 8 / paddleWidth;
            if (band < -3) band = -3;
            if (band > 3) band = 3;
            ball->y = (57 - 2) * 256;
            SetDirection(ball, (int)band);
            continue;
        }
        ball->y = y;
        if (ball->y > 62 * 256) {
            ball->active = 0;
            return;
        }
    }
}

 
static void Collect(char type)
{
    uint8_t i;
    uint8_t source = 3U;
    uint8_t free = 3U;

    ArcadeBeep(75);
    if (type == 'W') {
        wideSteps = (10000U / 20U);
        SetPaddle();
        return;
    }
    for (i = 0; i < 3U; ++i) {
        if (balls[i].active && source == 3U) source = i;
        if (!balls[i].active && free == 3U) free = i;
    }
    if (source != 3U && free != 3U) {
        Ball *copy = &balls[free];
        *copy = balls[source];
        SetDirection(copy, balls[source].vx >= 0 ? -2 : 2);
    }
}

 
static void MoveDrops(void)
{
    uint8_t i;
    for (i = 0; i < 2U; ++i) {
        Drop *drop = &drops[i];
        if (!drop->type) continue;
        drop->y += 256 / 2;
        if (drop->y >= (57 - 3) * 256 && drop->y < (57 + 3) * 256 &&
            drop->x + 2U >= paddleX && drop->x <= paddleX + paddleWidth + 1U) {
            char type = drop->type;
            drop->type = 0;
            Collect(type);
        } else if (drop->y >= 62 * 256) {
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

    for (i = 0; i < 3U; ++i) {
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
        ball->y = (62 - 2) * 256;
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
            if (y + dy >= 10 && y + dy <= 62) ArcadePixel(x + dx, y + dy, 1);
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
    for (x = 2; x <= 125; ++x) ArcadePixel(x, 10, 1);
    for (y = 10; y <= 62; ++y) {
        ArcadePixel(2, y, 1);
        ArcadePixel(125, y, 1);
    }

    for (i = 0; i < 4U * 8U; ++i) {
        uint8_t row;
        uint8_t col;
        if (!bricks[i]) continue;
        x = (uint8_t)BrickX(i % 8U);
        y = (uint8_t)BrickY(i / 8U);
        for (row = 0; row < 5U; ++row) {
            for (col = 0; col < 12U; ++col) {
                if (row == 0U || row == 4U || col == 0U || col == 11U ||
                    (bricks[i] == 2U && row == 2U)) ArcadePixel(x + col, y + row, 1);
            }
        }
    }

    for (x = paddleX; x < paddleX + paddleWidth; ++x) {
        for (y = 57; y < 57 + 3U; ++y) ArcadePixel(x, y, 1);
    }
    if (screen == SERVE) {
        DrawBall(paddleX + paddleWidth / 2U, 57 - 2U);
        ArcadeText(34, 43, "PB15 SERVE", 1);
    }
    for (i = 0; i < 3U; ++i) {
        if (balls[i].active) DrawBall((uint8_t)(balls[i].x / 256), (uint8_t)(balls[i].y / 256));
    }
    for (i = 0; i < 2U; ++i) {
        if (drops[i].type && drops[i].y / 256 <= 56U) {
            char label[2];

            label[0] = drops[i].type;
            label[1] = '\0';
            ArcadeText(drops[i].x - 2U, (uint8_t)(drops[i].y / 256), label, 1);
        }
    }
}

 
void BreakoutRender(void)
{
    char line[20];

    ArcadeClear();
    switch (screen) {
    case CHOOSE: {
        char difficultyLine[20];

        ArcadeText(25, 0, "BRICK BREAKER", 1);
        sprintf(difficultyLine, "Difficult : %s", rules[difficulty].name);
        ArcadeText(2, 24, difficultyLine, 1);
        ArcadeText(2, 36, "VR1 MOVE PB15 SERVE", 1);
        ArcadeText(2, 46, "2/8 DIFFICULTY", 1);
        ArcadeText(2, 56, "5/PB15 START 9 BACK", 1);
        break;
    }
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
