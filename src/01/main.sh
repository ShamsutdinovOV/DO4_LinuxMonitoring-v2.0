#!/bin/bash
chmod +rx ./DIR_TOUCH.sh
chmod +rx ./FILE_TOUCH.sh 
chmod +rx ./variables.sh 
chmod +rx ./ARRAY.sh 
chmod +rx ./INFO_TOUCH.sh 


if [ ! -d "$1" ]; then
echo "Необходимо указать путь. Повторите ввод"
exit
fi
ZERO=""
for i in "$1" "$2" "$3" "$4" "$5" "$6";
do
if [ "$ZERO" == "$i" ]; then
echo "Отстутствует аргумент"
exit
fi
done
if [ $# -ne 6 ]; then
     echo "Неправильное количество аргументов. Требуется 6 аргументов."
    exit 1
fi
for arg in "$2" "$4" "$6"; do
  if [[ "$arg" =~ ^[[:alpha:]]+$ ]]; then
  echo "Необходим числовой формат. Попробуйте заново"
  exit 1
  fi
done

./DIR_TOUCH.sh $1 $2 $3 $4 $5 $6





