#line 1 "..\\Maze.c"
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



 

#line 2 "..\\Maze.c"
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



 

#line 3 "..\\Maze.c"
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

#line 4 "..\\Maze.c"

#line 12 "..\\Maze.c"

typedef enum { CHOOSE, PLAY, PAUSE, LOSE } MazeScreen;

typedef struct {
    const char *name;
    uint16_t seconds;
} MazeRules;

static const MazeRules rules[] = {
    {"easy", 300}, {"normal", 180}, {"hard", 120}
};
static const int8_t offsets[] = {-(int)19U, -1, 1, 19U};
static const uint8_t directionKeys[] = {2, 4, 6, 8};
static uint8_t passages[(19U * 11U)];
static uint8_t fromStart[(19U * 11U)];
static uint8_t queue[(19U * 11U)];
static uint32_t rng;
static uint32_t level, score, best;
static uint32_t stepsLeft;
static uint8_t difficulty;
static uint8_t player, exitCell, keyCell, batteryCell;
static uint8_t power, hasKey, viewRadius;
static uint8_t repeatTimer;
static MazeScreen screen;

 
static uint32_t Random(void)
{
    rng ^= rng << 13;
    rng ^= rng >> 17;
    rng ^= rng << 5;
    return rng;
}

 
static void Flood(uint8_t start, uint8_t *result)
{
    uint8_t head = 0;
    uint8_t tail = 0;

    memset(result, 255U, (19U * 11U));
    result[start] = 0;
    queue[tail++] = start;
    while (head < tail) {
        uint8_t cell = queue[head++];
        uint8_t dir;

        for (dir = 0; dir < 4U; ++dir) {
            uint8_t next = (uint8_t)(cell + offsets[dir]);

             
            if (passages[next] && result[next] == 255U) {
                result[next] = result[cell] + 1U;
                queue[tail++] = next;
            }
        }
    }
}

 
static void Carve(void)
{
    uint8_t rooms[45];
    uint8_t depth = 1;

    memset(passages, 0, sizeof(passages));
    rooms[0] = (19U + 1U);
    passages[(19U + 1U)] = 1;
    while (depth) {
        uint8_t current = rooms[depth - 1U];
        uint8_t dir;
        uint8_t choices[4];
        uint8_t count = 0;

        for (dir = 0; dir < 4U; ++dir) {
            int x = current % 19U;
            int y = current / 19U;
            int next = current + 2 * offsets[dir];

            if ((dir == 0U && y < 3) || (dir == 1U && x < 3) ||
                (dir == 2U && x > (int)19U - 4) ||
                (dir == 3U && y > (int)11U - 4)) continue;
            if (!passages[next]) choices[count++] = dir;
        }

        if (!count) {
            --depth;
        } else {
            int step = offsets[choices[Random() % count]];
            uint8_t next = (uint8_t)(current + 2 * step);

            passages[current + step] = 1;
            passages[next] = 1;
            rooms[depth++] = next;
        }
    }
}

 
static uint8_t PickBatteryCell(void)
{
    uint8_t cell;
    uint8_t chosen = 255U;
    uint8_t count = 0;

    for (cell = 0; cell < (19U * 11U); ++cell) {
        if (!passages[cell] || cell == (19U + 1U) || cell == keyCell || cell == exitCell) continue;
        if (Random() % ++count == 0U) chosen = cell;
    }
    return chosen;
}

 
static void Generate(void)
{
    uint8_t cell;
    uint8_t count = 0;

    Carve();
    Flood((19U + 1U), fromStart);
    exitCell = (19U + 1U);
    for (cell = 0; cell < (19U * 11U); ++cell) {
        if (fromStart[cell] != 255U && fromStart[cell] > fromStart[exitCell]) {
            exitCell = cell;
        }
    }
    keyCell = 255U;
    for (cell = 0; cell < (19U * 11U); ++cell) {
        if (cell != exitCell && fromStart[cell] != 255U &&
            fromStart[cell] >= fromStart[exitCell] / 2U &&
            (cell % 19U) % 2U && (cell / 19U) % 2U) {
            if (Random() % ++count == 0U) keyCell = cell;
        }
    }
    batteryCell = PickBatteryCell();
}

 
static uint8_t ViewRadius(void)
{
    return power ? viewRadius : 1U;
}

 
static uint16_t Seconds(void)
{
    return (uint16_t)((stepsLeft + (1000U / 20U) - 1U) / (1000U / 20U));
}

 
static void StartLevel(void)
{
    Generate();
    player = (19U + 1U);
    stepsLeft = rules[difficulty].seconds * (1000U / 20U);
    power = 100;
    hasKey = repeatTimer = 0;
    viewRadius = 2;
    ArcadeSevenSegment(Seconds(), 1U);
    screen = PLAY;
}

 
static void StartRun(void)
{
    level = 1;
    score = 0;
    ArcadeBeep(0);
    StartLevel();
}

 
static void ClearLevel(void)
{
    score += 100U + (stepsLeft / (1000U / 20U)) * 10U;
    if (score > best) best = score;
    ++level;
    StartLevel();
    ArcadeBeep(100);
}

 
static void Move(uint8_t dir)
{
    uint8_t next = (uint8_t)(player + offsets[dir]);

    if (!passages[next]) return;
    player = next;
    if (player == keyCell && !hasKey) {
        hasKey = 1;
        ArcadeBeep(50);
    }
    if (player == batteryCell) {
        power = power > 70U ? 100U : power + 30U;
        batteryCell = 255U;
    }
}

 
static uint8_t Direction(uint8_t key)
{
    uint8_t dir;

    for (dir = 0; dir < 4U; ++dir) {
        if (directionKeys[dir] == key) return dir;
    }
    return 255U;
}

 
void MazeInit(uint32_t seed)
{
    rng = seed ? seed : 1U;
    difficulty = 1;
    screen = CHOOSE;
}

 
uint8_t MazeKey(uint8_t key)
{
    switch (screen) {
    case CHOOSE:
        if (key == 9U) return 0;
        if (key == 2U && difficulty) --difficulty;
        if (key == 8U && difficulty < 2U) ++difficulty;
        if (key == 5U) StartRun();
        break;
    case PLAY:
        if (key == 9U) {
            screen = PAUSE;
            ArcadeBeep(0);
        } else {
            uint8_t dir = Direction(key);
            if (dir != 255U) {
                Move(dir);
                repeatTimer = 7;
            }
        }
        break;
    case PAUSE:
        if (key == 9U) return 0;
        if (key == 5U) screen = PLAY;
        if (key == 1U) StartRun();
        break;
    case LOSE:
        if (key == 9U) return 0;
        if (key == 5U) StartRun();
        break;
    }
    return 1;
}

 
void MazeUpdate(uint16_t adc, uint8_t heldKey)
{
    uint8_t dir;
    uint8_t drain;

    if (screen != PLAY) return;
    viewRadius = adc < 1365U ? 1U : adc < 2730U ? 2U : 3U;
    --stepsLeft;
    if (!1 && stepsLeft % (1000U / 20U) == 0U) {
        drain = ViewRadius() == 3U ? 4U : ViewRadius();
        power = power > drain ? power - drain : 0U;
    }

    dir = Direction(heldKey);
    if (repeatTimer) --repeatTimer;
    if (dir != 255U && !repeatTimer) {
        Move(dir);
        repeatTimer = 7;
    }

    if (!stepsLeft) {
        screen = LOSE;
    } else if (hasKey && player == exitCell) {
        ClearLevel();
        return;
    }
    ArcadeSevenSegment(Seconds(), 1U);
}

 
static void Pixel(uint8_t x, uint8_t y)
{
    ArcadePixel(x, y, 1);
}

 
static void Symbol(uint8_t x, uint8_t y, uint8_t kind)
{
    static const uint8_t rows[][5] = {
        {31, 31, 31, 31, 31},  
        {4, 4, 31, 4, 4},      
        {4, 10, 17, 10, 4},    
        {31, 17, 21, 17, 31},  
        {31, 17, 17, 17, 31},  
        {0, 0, 31, 0, 0}       
    };
    uint8_t row;
    uint8_t col;

    for (row = 0; row < 5U; ++row) {
        for (col = 0; col < 5U; ++col) {
            if (rows[kind][row] & (1U << col)) Pixel(x + col, y + row);
        }
    }
}

 
static void DrawMaze(void)
{
    int radius = ViewRadius();
    int playerX = player % 19U;
    int playerY = player / 19U;
    int dx;
    int dy;
    uint8_t x;
    uint8_t y;

    for (dy = -radius; dy <= radius; ++dy) {
        for (dx = -radius; dx <= radius; ++dx) {
            int mapX = playerX + dx;
            int mapY = playerY + dy;
            uint8_t cell;

            if (mapX < 0 || mapX >= (int)19U ||
                mapY < 0 || mapY >= (int)11U) continue;
            cell = (uint8_t)(mapY * 19U + mapX);
            x = (uint8_t)(47 + dx * 5);
            y = (uint8_t)(29 + dy * 5);

            if (!passages[cell]) Symbol(x, y, 0);
            else if (cell == player) Symbol(x, y, 1);
            else if (cell == keyCell && !hasKey) Symbol(x, y, 2);
            else if (cell == exitCell) Symbol(x, y, hasKey ? 4U : 3U);
            else if (cell == batteryCell) Symbol(x, y, 5);
        }
    }

    ArcadeText(99, 4, "PWR", 1);
    for (x = 99; x < 125U; ++x) {
        for (y = 14; y < 21U; ++y) {
            if (y == 14U || y == 20U || x == 99U || x == 124U ||
                x - 100 < (int)(power * 24U / 100U)) Pixel(x, y);
        }
    }

    ArcadeText(99, 29, hasKey ? "KEY+" : "KEY-", 1);
}

 
static void DrawProgress(uint8_t levelY, uint8_t scoreY)
{
    char line[17];

    sprintf(line, "LEVEL %lu", (unsigned long)level);
    ArcadeText(2, levelY, line, 1);
    sprintf(line, "SCORE %lu", (unsigned long)score);
    ArcadeText(2, scoreY, line, 1);
}

 
void MazeRender(void)
{
    ArcadeClear();
    switch (screen) {
    case CHOOSE: {
        char difficultyLine[20];

        ArcadeText(31, 0, "MAZE ESCAPE", 1);
        sprintf(difficultyLine, "Difficult : %s", rules[difficulty].name);
        ArcadeText(2, 24, difficultyLine, 1);
        ArcadeText(2, 36, "2468 MOVE VR1 VIEW", 1);
        ArcadeText(2, 46, "2/8 DIFFICULTY", 1);
        ArcadeText(2, 56, "5/PB15 START 9 BACK", 1);
        break;
    }
    case PLAY:
        DrawMaze();
        DrawProgress(49, 57);
        break;
    case PAUSE:
        ArcadeText(34, 8, "MAZE PAUSE", 1);
        ArcadeText(16, 27, "5/PB15 RESUME", 1);
        ArcadeText(16, 39, "1 RESTART", 1);
        ArcadeText(16, 51, "9 MENU", 1);
        break;
    case LOSE: {
        char line[17];

        ArcadeText(37, 5, "GAME OVER", 1);
        DrawProgress(17, 28);
        sprintf(line, "BEST  %lu", (unsigned long)best);
        ArcadeText(2, 39, line, 1);
        ArcadeText(6, 54, "5/PB15 RETRY 9 MENU", 1);
        break;
    }
    }
    ArcadePresent();
}

 
void MazeExit(void)
{
    ArcadeBeep(0);
    ArcadeSevenSegment(0U, 0U);
}
