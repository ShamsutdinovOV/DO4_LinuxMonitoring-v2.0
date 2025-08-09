#include "main.h"


void url_agent(int count){
// srand(time(NULL));
char filename[10];
char *url[] = {  "/index.html", "/main.css", "/app.js", 
    "/images/logo.png", "/api/data", "/users/profile",
    "/products/123", "/search?q=test", "/wp-admin/login.php",
    "/favicon.ico", "/robots.txt", "/sitemap.xml"  };

int code = rand() % 12;

sprintf(filename, "%d.log", count );
FILE *file = fopen(filename, "a");
if (file){
fprintf (file, " %s", url[code]);
fclose(file);
} else {
    printf("Файл не существует");
}
}