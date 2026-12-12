#line 1 "..\\Racing.c"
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



 

#line 2 "..\\Racing.c"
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



 

#line 3 "..\\Racing.c"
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

#line 4 "..\\Racing.c"

#line 11 "..\\Racing.c"
 




typedef enum { CHOOSE, RUNNING, PAUSED, LOST } RaceScreen;

typedef struct {
    uint8_t minGap;
    uint8_t maxGap;
    uint8_t initialSpeed;
    uint8_t accelerationPercent;
    const char *name;
} Difficulty;

typedef struct {
    int32_t aheadMm;
    uint8_t lanes;
    uint8_t barrierLane;
} Traffic;

typedef struct {
    int32_t aheadMm;
    uint8_t lane;
    uint8_t active;
} ShieldPickup;

static const Difficulty difficulties[] = {
    {65U, 90U, 40U, 5U, "easy"},
    {50U, 70U, 50U, 10U, "normal"},
    {40U, 60U, 60U, 15U, "hard"}
};
static const uint8_t laneY[] = {20U, 37U, 54U};
static const uint8_t car[] = {0x38, 0x7C, 0xFE, 0x7F, 0x63, 0x63, 0x63,
                              0x63, 0x63, 0x63, 0x7F, 0xFE, 0x7C, 0x38};
static RaceScreen screen;
static Traffic traffic[8U];
static ShieldPickup pickup;
static uint32_t randomState, distanceMeters, bestScore, speedCenti;
static uint32_t spawnRemainingMm;
static uint16_t meterRemainder, travelRemainder, speedTicks, shieldTicks;
static uint8_t roadPhase, difficulty, lives, shields, lane, invulnerable;

 
static uint32_t NextRandom(void)
{
    randomState ^= randomState << 13;
    randomState ^= randomState >> 17;
    randomState ^= randomState << 5;
    return randomState;
}

 
static void ShowIndicators(void)
{
    ArcadeLEDs((uint8_t)((1U << shields) - 1U));
    ArcadeSevenSegment((uint16_t)(speedCenti / 100U), 1);
}

 
static void StartRace(void)
{
    memset(traffic, 0, sizeof(traffic));
    memset(&pickup, 0, sizeof(pickup));
    distanceMeters = 0;
    meterRemainder = travelRemainder = 0;
    speedTicks = shieldTicks = 0;
    roadPhase = 0;
    spawnRemainingMm = 4000U;
    speedCenti = (uint32_t)difficulties[difficulty].initialSpeed * 100U;
    lives = 3;
    shields = 0;
    lane = 1;
    invulnerable = 0;
    screen = RUNNING;
    ArcadeBeep(0);
    ShowIndicators();
}

 
void RacingInit(uint32_t seed)
{
    randomState = seed ? seed : 1U;
    difficulty = 1;
    screen = CHOOSE;
    ArcadeLEDs(0);
}

 
uint8_t RacingKey(uint8_t key)
{
    switch (screen) {
    case CHOOSE:
        if (key == 9U) return 0U;
        if (key == 2U && difficulty > 0U) --difficulty;
        if (key == 8U && difficulty < 2U) ++difficulty;
        if (key == 5U) StartRace();
        break;
    case RUNNING:
        if (key == 9U) {
            screen = PAUSED;
            ArcadeBeep(0);
        }
        break;
    case PAUSED:
        if (key == 9U) return 0U;
        if (key == 5U) screen = RUNNING;
        if (key == 1U) StartRace();
        break;
    case LOST:
        if (key == 9U) return 0U;
        if (key == 5U) StartRace();
        break;
    }
    return 1U;
}

 
static void SpawnTraffic(uint32_t stepMm)
{
    const Difficulty *rules = &difficulties[difficulty];
    uint8_t index;
    uint32_t gapMm;

    for (index = 0; index < 8U; ++index) {
        Traffic *batch = &traffic[index];
        uint8_t first;
        if (batch->lanes != 0U) continue;
        first = (uint8_t)(NextRandom() % 3U);
        batch->lanes = (uint8_t)(1U << first);
        batch->barrierLane = 3U;
        if (NextRandom() % 3U <= difficulty) {
            uint8_t second = (uint8_t)((first + 1U + NextRandom() % 2U) % 3U);
            batch->lanes |= (uint8_t)(1U << second);
            batch->barrierLane = second;
        }
        if (pickup.active && pickup.aheadMm > 55000L - 7000L) {
            batch->lanes &= (uint8_t)~(1U << pickup.lane);
        }
        batch->aheadMm = 55000L;
        break;
    }

    gapMm = 1000U * (rules->minGap + NextRandom() % (rules->maxGap - rules->minGap + 1U));
     
    spawnRemainingMm = gapMm > stepMm * 30U ? gapMm : stepMm * 30U;
}

 
static void SpawnShield(void)
{
    uint8_t blocked = 0;
    uint8_t index;
    uint8_t choice = (uint8_t)(NextRandom() % 3U);

    for (index = 0; index < 8U; ++index) {
        if (traffic[index].aheadMm > 55000L - 7000L) {
            blocked |= traffic[index].lanes;
        }
    }
    for (index = 0; index < 3U; ++index) {
        uint8_t candidate = (choice + index) % 3U;
        if (!(blocked & (1U << candidate))) {
            pickup.active = 1;
            pickup.lane = candidate;
            pickup.aheadMm = 55000L;
            return;
        }
    }
}

 
static uint8_t CrossesPlayer(int32_t before, int32_t after)
{
    return before > -14L * 500L && after < 14L * 500L;
}

 
static void UpdateShield(uint32_t stepMm)
{
    int32_t before;
    if (!pickup.active) return;
    before = pickup.aheadMm;
    pickup.aheadMm -= (int32_t)stepMm;
    if (lane == pickup.lane && CrossesPlayer(before, pickup.aheadMm)) {
        if (shields < 4U) ++shields;
        pickup.active = 0;
        ArcadeBeep(50);
    } else if (pickup.aheadMm <= -(12 + 14L) * 500L) {
        pickup.active = 0;
    }
}

 
static void UpdateTraffic(uint32_t stepMm)
{
    uint8_t index;
    uint8_t laneMask = (uint8_t)(1U << lane);

    for (index = 0; index < 8U; ++index) {
        Traffic *batch = &traffic[index];
        int32_t before;
        if (!batch->lanes) continue;
        before = batch->aheadMm;
        batch->aheadMm -= (int32_t)stepMm;
        if (!invulnerable && (batch->lanes & laneMask) &&
            CrossesPlayer(before, batch->aheadMm)) {
            batch->lanes &= (uint8_t)~laneMask;
            if (shields) {
                --shields;
                ArcadeBeep(60);
            } else {
                --lives;
                ArcadeBeep(160);
            }
            invulnerable = (1000U / 20U);
        }
        if (batch->aheadMm <= -(12 + 14L) * 500L) batch->lanes = 0;
    }
}

 
void RacingUpdate(uint16_t adc, uint8_t heldKey)
{
    uint32_t numerator;
    uint32_t stepMm;
    uint32_t meters;
    (void)heldKey;

    if (screen != RUNNING) return;
    lane = adc <= 1365U ? 0U : adc <= 2730U ? 1U : 2U;
    if (++speedTicks == (10000U / 20U)) {
        speedTicks = 0;
        speedCenti = (speedCenti * (100U + difficulties[difficulty].accelerationPercent) + 50U) / 100U;
        if (speedCenti > 999900UL) speedCenti = 999900UL;
    }
     
    numerator = speedCenti * 20U + travelRemainder;
    stepMm = numerator / 360U;
    travelRemainder = (uint16_t)(numerator % 360U);
    meters = (meterRemainder + stepMm) / 1000U;
    meterRemainder = (uint16_t)((meterRemainder + stepMm) % 1000U);
    if (4294967295u - distanceMeters < meters) distanceMeters = 4294967295u;
    else distanceMeters += meters;
    roadPhase = (uint8_t)((roadPhase + meters * 2U) % 12U);

    if (invulnerable) --invulnerable;
    UpdateShield(stepMm);
    UpdateTraffic(stepMm);
    if (!lives) {
        screen = LOST;
        if (distanceMeters > bestScore) bestScore = distanceMeters;
        ShowIndicators();
        return;
    }

    if (stepMm >= spawnRemainingMm) SpawnTraffic(stepMm);
    else spawnRemainingMm -= stepMm;
    if (++shieldTicks == (20000U / 20U)) {
        shieldTicks = 0;
        SpawnShield();
    }
    ShowIndicators();
}

 
static void DrawCar(int x, uint8_t y, uint8_t player)
{
    uint8_t col, row;
    for (col = 0; col < sizeof(car); ++col) {
        uint8_t pixels = car[col];
        if (player && col >= 2U && col <= 11U) pixels &= 0xE7U;
        if (x + col < 0 || x + col >= 128) continue;
        for (row = 0; row < 8U; ++row) {
            if (pixels & (1U << row)) ArcadePixel((uint8_t)(x + col), y - 4U + row, 1);
        }
    }
}

 
static void DrawBarrier(int x, uint8_t y)
{
    uint8_t row, col;
    for (col = 0; col < 14U; ++col) {
        if (x + col < 0 || x + col >= 128) continue;
        for (row = 0; row < 8U; ++row) {
            if (col == 0U || col == 13U || row == 0U || row == 7U ||
                col == 3U + row || col == 10U - row) {
                ArcadePixel((uint8_t)(x + col), y - 4U + row, 1);
            }
        }
    }
}

 
static void DrawShield(int x, uint8_t y)
{
    static const uint8_t rows[] = {0x7C,0x44,0x44,0x44,0x44,0x28,0x10};
    uint8_t row, col;
    for (row = 0; row < 7U; ++row) {
        for (col = 0; col < 7U; ++col) {
            if (x + col >= 0 && x + col < 128 && (rows[row] & (1U << col))) {
                ArcadePixel((uint8_t)(x + col), y - 3U + row, 1);
            }
        }
    }
}

 
static void DrawRace(void)
{
    char hud[22];
    uint8_t x, index;

    sprintf(hud, "H%u S%u %luM", (unsigned int)lives, (unsigned int)shields,
            (unsigned long)distanceMeters);
    ArcadeText(2, 2, hud, 1);
    for (x = 0; x < 128U; ++x) {
        ArcadePixel(x, 12, 1);
        ArcadePixel(x, 61, 1);
        if ((x + roadPhase) % 12U < 6U) {
            ArcadePixel(x, 28, 1);
            ArcadePixel(x, 45, 1);
        }
    }
    for (index = 0; index < 8U; ++index) {
        uint8_t obstacleLane;
        int position = 12 + (int)(traffic[index].aheadMm / 500L);
        for (obstacleLane = 0; obstacleLane < 3U; ++obstacleLane) {
            if (!(traffic[index].lanes & (1U << obstacleLane))) continue;
            if (obstacleLane == traffic[index].barrierLane) DrawBarrier(position, laneY[obstacleLane]);
            else DrawCar(position, laneY[obstacleLane], 0);
        }
    }
    if (pickup.active) {
        DrawShield(12 + (int)(pickup.aheadMm / 500L), laneY[pickup.lane]);
    }
    if ((invulnerable / 5U) % 2U == 0U) DrawCar(12, laneY[lane], 1);
}

 
void RacingRender(void)
{
    ArcadeClear();
    switch (screen) {
    case CHOOSE: {
        char difficultyLine[20];

        ArcadeText(46, 0, "RACING", 1);
        sprintf(difficultyLine, "Difficult : %s", difficulties[difficulty].name);
        ArcadeText(2, 24, difficultyLine, 1);
        ArcadeText(2, 36, "VR1 CHANGE LANE", 1);
        ArcadeText(2, 46, "2/8 DIFFICULTY", 1);
        ArcadeText(2, 56, "5/PB15 START 9 BACK", 1);
        break;
    }
    case RUNNING:
        DrawRace();
        break;
    case PAUSED:
        ArcadeText(28, 8, "RACING PAUSE", 1);
        ArcadeText(16, 27, "5/PB15 RESUME", 1);
        ArcadeText(16, 39, "1 RESTART", 1);
        ArcadeText(16, 51, "9 MENU", 1);
        break;
    case LOST: {
        char line[22];
        ArcadeText(37, 8, "GAME OVER", 1);
        sprintf(line, "SCORE %lu", (unsigned long)distanceMeters);
        ArcadeText(8, 26, line, 1);
        sprintf(line, "BEST  %lu", (unsigned long)bestScore);
        ArcadeText(8, 37, line, 1);
        ArcadeText(6, 54, "5/PB15 RETRY 9 MENU", 1);
        break;
    }
    }
    ArcadePresent();
}

 
void RacingExit(void)
{
    ArcadeBeep(0);
    ArcadeLEDs(0);
    ArcadeSevenSegment(0, 0);
}
