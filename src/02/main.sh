#!/bin/bash
chmod +rx ./DIR_TOUCH.sh
chmod +rx ./FILE_TOUCH.sh 
chmod +rx ./variables.sh 
chmod +rx ./ARRAY.sh 
chmod +rx ./INFO_TOUCH.sh 


start=$(date +%s)
TIME_START=$(date +%T)
ZERO=""
for i in "$1" "$2" "$3";
do
if [ "$ZERO" == "$i" ]; then
echo "Отстутствует аргумент"
exit
fi
done
if [ $# -ne 3 ]; then
     echo "Неправильное количество аргументов. Требуется 3 аргументa."
    exit 1
fi
if [[ "$3" =~ ^[[:alpha:]]+$ ]]; then
  echo "Необходим числовой формат. Попробуйте заново"
  exit 1
fi

if [ "$3" -gt 100 ]; then
echo "Превышен допустимый размер файла: не более 100 Мb"
exit
fi

./DIR_TOUCH.sh $1 $2 $3 
end=$(date +%s)
timescr=$(($end - $start))
TIME_END=$(date +%T)
echo "Script start time = $TIME_START" >> info.log
echo "Script end time = $TIME_END" >> info.log
echo "Script execution time (in seconds) = $timescr" >> info.log


