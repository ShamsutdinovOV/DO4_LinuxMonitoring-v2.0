#!/bin/bash
source ./variables.sh $1 $2 $3 
source ./ARRAY.sh $1 $2 $3 

while [ "$m" -le $COUNTDIR ]
do
> 2.txt
# for i in "${arr_path[@]}"
# do
# printf "%s\n" "$i"  
# done  >> path.txt 
if [ -f path.txt ]; then
STRING_NUM=$( wc -l path.txt | awk '{print $1}' ) #количество строк для диапазона RANDOM
else
echo "Файл не существует"
exit
fi


NUM_RAND=$((RANDOM%STRING_NUM + 1))
PATH_RANDOM=$(sed -n "${NUM_RAND}p" "path.txt" | awk '{print $1}')
if [ ! -d "$PATH_RANDOM" ]; then
echo "$PATH_RANDOM Необходимо указать путь. Повторите ввод"
exit
else


for i in "${array2[@]}"
do
    printf "%s " "$i" >> 2.txt
done
element_count2=${#array2[@]}
COUNT4=$(( 5 - $element_count))

    if [ "$element_count" -lt 5 ] && [ $COUNT4 -gt 0 ];
    then
        while [ "$n" -lt $COUNT4 ]
        do
        printf "%s " "$NFD" >> 1.txt
        n=$((n + 1))
        done
        element_count=$(($element_count + 1)) 
        
    fi
element_count=$(($element_count + 1))    

DIRNAME=$(tr -d '[:space:]' < 1.txt)
mkdir -p "$PATH_RANDOM/${DIRNAME}_$TIME"   

source ./FILE_TOUCH.sh $1 $2 $3 


printf "%s " "$NFD" >> 1.txt
source ./INFO_TOUCH.sh $1 $2 $3
m=$((m + 1))

x="1"
y="0"

 fi
done 
