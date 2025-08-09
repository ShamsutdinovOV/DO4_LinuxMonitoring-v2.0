#include "main.h"

struct tm Date;

int main() {
    time_t mytime = time(NULL);
    struct tm *now = localtime(&mytime);
    srand(time(NULL));
    int count = 1;
    int day_time = now->tm_mday - 5;
    while (count < 6) {
        init_Date();
        srand(Date.tm_sec);
        int count_note = 100 + rand() % 1000;

        for (int i = 0; i <= count_note; i++) {
            ip_adress(count);
            code(count);
            method(count);

            date(count, day_time);
            url_agent(count);
            agent(count);
        }
        day_time++;
        count++;
    }
    
    system("/mnt/DO4_LinuxMonitoring_v2.0.ID_356280-1/src/04/sort.sh");
    return 0;
}
