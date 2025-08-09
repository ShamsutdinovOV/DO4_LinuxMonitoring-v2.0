#!/bin/bash

> 1.txt

> 3.txt
for i in "${arr_path[@]}"
do
printf "%s\n " "$i"  
done  >> path.txt 

for i in "${array[@]}"
do
if [[ ! "$i" =~ ^[[:alpha:]]+$ ]]; then
echo "В названии папки только текст"
rm 1.txt
exit
fi
printf "%s " "$i" >> 1.txt
done

for i in "${array2[@]}"
do 
if [[ "$i" =~ ^[[:digit:]]+$ ]]; then
echo "В названии файла не должно быть цифр"
exit
rm 2.txt
fi
printf "%s " "$i" >> 2.txt
done

for i in "${array3[@]}"
do
if [[ "$i" =~ ^[[:digit:]]+$ ]]; then
echo "В расширении не должно быть цифр"
exit
fi
printf "%s " "$i" >> 3.txt
done
if [ -f path.txt ]; then
STRING_NUM=$( wc -l path.txt | awk '{print $1}' ) #количество строк для диапазона RANDOM
else
echo "Файл не существует"
exit
fi


NFD=$(awk '{print $NF}' 1.txt)
NFF=$(awk '{print $NF}' 2.txt)
element_count=${#array[*]}
element_count2=${#array2[*]}
element_count3=${#array3[*]}
if [ $element_count3 -gt 3 ]; then
echo "Ошибка: Расширение имеет более 3-х символов"
exit
fi