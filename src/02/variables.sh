#!/bin/bash
export readonly COUNTDIR=$((RANDOM%100+1))
echo "Количество папок: $COUNTDIR"
export COUNTFILE=$((RANDOM%10+1))

export MATRIXDIR=$1 #список букв названия папки
export MATRIXFILE=$2
export SIZE=$3 #размер файла
export TIME=$(date +%d%m%Y)
export GIGA=$((1024 * 1024))
export arr_path=($(sudo find /tmp /home /var -type d -perm -u=w 2>/dev/null))

export array=($(grep -o . <<< "$MATRIXDIR"))
export print1=($(awk -F. '{print $1}' <<< "$MATRIXFILE"))
export print2=($(awk -F. '{print $2}' <<< "$MATRIXFILE"))
if [ ! "$print2" ]; then
echo "Не указано расширение файла"
exit
fi
export array2=($(grep -o . <<< "$print1"))
export array3=($(grep -o . <<< "$print2"))
export n="0"
export m="1"
export x="1"
export y="0"



