#include "main.h"


void method (int count){
// srand(time(NULL));
char filename[10];
char *method[]={"GET", "POST", "PUT", "PATCH", "DELETE"};
int code = rand() % 5;

sprintf(filename, "%d.log", count );
FILE *file = fopen(filename, "a");
if (file){
fprintf (file, " %s", method[code]);
fclose(file);
} else {
    printf("Файл не существует");
}
}