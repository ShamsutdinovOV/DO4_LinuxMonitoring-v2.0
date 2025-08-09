#include "main.h"



void ip_adress (int count){
// srand(time(NULL));
int ip[4];
char filename[10];
for (int i = 0; i < 4; i++){
ip[i] = 1 + rand() % 254;
}
sprintf(filename, "%d.log", count );
FILE *file = fopen(filename, "a+");
if (file){
fprintf (file, "%d.%d.%d.%d", ip[0], ip[1], ip[2], ip[3]);
fclose(file);

} else {
    printf("Файл не существует");
}
}