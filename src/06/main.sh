#!/bin/bash
chmod +rwx "/mnt/DO4_LinuxMonitoring_v2.0.ID_356280-1/src/04/sort.sh";
gcc -Wall -Werror -Wextra ../04/agent.c ../04/code.c ../04/date.c ../04/ip.c ../04/main.c ../04/metod.c ../04/url.c
./a.out
mv 1.log 2.log 3.log 4.log 5.log ../04

 goaccess ../04/*.log --log-format='%h %s %m %d:%t %b %U %u' --date-format="%d/%m/%Y" --time-format="%H:%M:%S" -o index.html










rm -rf ../04/1.log ../04/2.log ../04/3.log ../04/4.log ../04/5.log ./a.out