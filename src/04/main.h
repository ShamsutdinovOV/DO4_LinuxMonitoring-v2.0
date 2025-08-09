#ifndef MAIN_H
#define MAIN_H
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

extern struct tm Date;


void init_Date();
void ip_adress (int count);
void code (int count);
void method (int count);
void agent (int count);
int date (int count, int  day_time);
void url_agent(int count);

#endif