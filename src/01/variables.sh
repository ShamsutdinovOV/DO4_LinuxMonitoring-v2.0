#!/bin/bash
export DIR=$1 #путь
export COUNTDIR=$2 #количество папок
export MATRIXDIR=$3 #список букв названия папки
export LENDIR=7
export COUNTFILE=$4
export MATRIXFILE=$5
export LENFILE=7
export SIZE=$6 #размер файла
export FILENAME=$RANDOM.$RANDOM
export TIME=$(date +%d%m%Y)
export GIGA=$((1024 * 1024))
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
