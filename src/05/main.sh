#!/bin/bash
chmod +rwx ./sort.sh
gcc -Wall -Werror -Wextra ../04/agent.c ../04/code.c ../04/date.c ../04/ip.c ../04/main.c ../04/metod.c ../04/url.c
./a.out
mv 1.txt 2.txt 3.txt 4.txt 5.txt ../04
ZERO=""
if [ "$ZERO" == "$i" ]; then
echo "Отстутствует аргумент"
exit
fi
done
if [ $# -ne 1 ]; then
     echo "Неправильное количество аргументов. Требуется 1 аргумент."
    exit 1
fi
if [[ "$3" =~ ^[[:alpha:]]+$ ]]; then
  echo "Необходим числовой формат. Попробуйте заново"
  exit 1
fi
./sort.sh $1
rm -rf ../04/1.txt ../04/2.txt ../04/3.txt ../04/4.txt ../04/5.txt a.out 