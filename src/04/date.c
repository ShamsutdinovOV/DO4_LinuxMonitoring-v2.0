#include "main.h"
void init_Date(){
    // Date.tm_mday = 1 + rand()%31,
    // Date.tm_mon = 0 + rand()%4,
    // Date.tm_year = 125,
    Date.tm_hour = 0 + rand()%24,
    Date.tm_min = 0 + rand()%59,
    Date.tm_sec = 0 + rand()%60;
}


int date (int count, int tm_day){

 
init_Date();
    int flag = 0;
char filename[10];
char str[50];
strftime(str, sizeof(str), "%T", &Date);
sprintf(filename, "%d.log", count );
FILE *file = fopen(filename, "a");
if (file){
fprintf (file, " %d/%d/%d:%s %d", tm_day, 5, 2025, str, +0030 ); 
fclose(file);
}else{
flag = 1;
printf("Файл не существует");
}
return flag;
}
