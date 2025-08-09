#include "main.h"


void agent (int count){
// srand(time(NULL));
char filename[10];
char *user_agent[] = {  "Mozilla/5.0 (X11; ; Linux i686; rv:1.9.2.20) Gecko/20110805",
                        "Mozilla/5.0 (X11; Linux x86_64; CentOS Ubuntu 19.04) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/118.0.5957.0 Safari/537.36",
                        "Opera/9.80 (X11; Linux i686; Ubuntu/14.10) Presto/2.12.388 Version/12.16.2",
                        "Mozilla/5.0 (X11; U; Linux x86_64; en-us) AppleWebKit/531.2+ (KHTML, like Gecko) Version/5.0 Safari/531.2+",
                        "Mozilla/5.0 (Windows NT 6.1; WOW64; Trident/7.0; AS; rv:11.0) like Gecko",
                        "Mozilla/5.0 (Windows NT 10.0) AppleWebKit/537.36 (KHTML, like Gecko) Edge/79.0.1451.30 Safari/537.36",
                        "Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)",
                        "python-requests/2.31.0",  };

int code =rand() % 8;

sprintf(filename, "%d.log", count );
FILE *file = fopen(filename, "a");
if (file){
fprintf (file, " %s\n", user_agent[code]);
fclose(file);
} else {
    printf("Файл не существует");
}
}