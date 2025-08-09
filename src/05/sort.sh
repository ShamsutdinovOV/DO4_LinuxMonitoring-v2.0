#!/bin/bash
if [ "$1" == 1 ]; then
for i in "1" "2" "3" "4" "5";
do
cat "../04/$i.txt" >> all.txt
done
ip_adr=$(sort -k2 all.txt | awk '{print $0}')
echo "$ip_adr"  > all.txt #перед пуш добавить вывод в консоль через кэт
fi

if [ "$1" == 2 ]; then
for i in "1" "2" "3" "4" "5";
do
cat "../04/$i.txt" >> all.txt
done
ip_adr=$(awk '{print $1}' all.txt | uniq -u) 
echo "$ip_adr"  > all_.txt #перед пуш добавить вывод в консоль через кэт
fi

if [ "$1" == 3 ]; then
for i in "1" "2" "3" "4" "5";
do
cat "../04/$i.txt" >> all.txt
done
ip_adr=$( awk '$2 ~ /^[45]/ {print}' all.txt)
echo "$ip_adr"  > all.txt
fi

if [ "$1" == 4 ]; then
for i in "1" "2" "3" "4" "5";
do
cat "../04/$i.txt" >> all.txt
done
ip_adr=$( awk '$2 ~ /^[45]/ {print $1}' all.txt | uniq -u)
echo "$ip_adr"  > all_err.txt
fi





# ip_adr=$(awk '{print $2}' all.txt | grep -E "^4|^5" | awk '{print $1 $2}') #должен быть флаг -u, но для наглядности -с (показывает колич повторов)
# echo "$ip_adr"  > all.txt #перед пуш добавить вывод в консоль через кэт
