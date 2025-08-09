#!/bin/bash
source ./variables.sh $1 $2 $3 $4 $5 $6
source ./ARRAY.sh $1 $2 $3 $4 $5 $6

while [ "$m" -le $COUNTDIR ]
do
> 2.txt
for i in "${array2[@]}"
do
    printf "%s " "$i" >> 2.txt
done
element_count2=${#array2[@]}
COUNT4=$(( 4 - $element_count))

    if [ "$element_count" -lt 4 ] && [ $COUNT4 -gt 0 ];
    then
    echo "Разница кол.папок и символов: $COUNTNF" 
        while [ "$n" -lt $COUNT4 ]
        do
        printf "%s " "$NF" >> 1.txt
        n=$((n + 1))
        done
        element_count=$(($element_count + 1)) 
        
    fi
element_count=$(($element_count + 1))        
DIRNAME=$(tr -d '[:space:]' < 1.txt)
mkdir -p "$DIR/${DIRNAME}_$TIME"    
source ./FILE_TOUCH.sh $1 $2 $3 $4 $5 $6


printf "%s " "$NF" >> 1.txt
m=$((m + 1))

x="1"
y="0"
done 
./INFO_TOUCH.sh $1 $2 $3 $4 $5 $6