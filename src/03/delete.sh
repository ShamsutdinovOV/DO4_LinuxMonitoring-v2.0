#!/bin/bash


if [ "$1" -eq 1 ]; then
COUNT_STRING=$(wc -l ../02/info.log | awk '{print $1}')
echo "Количество файлов: $COUNT_STRING" 
    for ((i=2; i <= COUNT_STRING - 3; i++)); do
    DEL_FILE=$(sed -n "${i}p" "../02/info.log" | awk -F, '{print $1}')
            sudo rm -rf "$DEL_FILE"
    done
fi

if [ "$1" -eq 2 ]; then
echo -n "Введите начальное время с точностью до минуты:"
read BEGIN
echo -n "Введите конечное время с точностью до минуты:"
read END_TIME

BEGIN1=$(echo $BEGIN | awk -F: '{print $1}')
BEGIN2=$(echo $BEGIN | awk -F: '{print $2}')
BEGIN_MIN=$((10#$BEGIN1 * 60 + 10#$BEGIN2))

END_TIME1=$(echo $END_TIME | awk -F: '{print $1}' )
END_TIME2=$(echo $END_TIME | awk -F: '{print $2}' )
END_MIN=$((10#$END_TIME1 * 60 + 10#$END_TIME2))

PRESENT_TIME1=$(date +%H)
PRESENT_TIME2=$(date +%M)
PRESENT_MIN=$((10#$PRESENT_TIME1 * 60 + 10#$PRESENT_TIME2))

BEGIN_RESULT=$(($PRESENT_MIN - $BEGIN_MIN))
END_RESULT=$(($PRESENT_MIN - $END_MIN))
FILENAME=$(sudo find / -perm 755 -mmin +$END_RESULT -a -mmin -$BEGIN_RESULT 2>/dev/null)
rm -rf "$FILENAME"
fi

if [ "$1" -eq 3 ]; then

sudo find / -type d -name  "*_*" 2>/dev/null  -exec bash -c '
for filename; do
    name=$(basename $filename)
    PART1=$(echo $name | awk -F_ '\''{print $1}'\'')
    PART2=$(echo $name | awk -F_ '\''{print $2}'\'')
    if [[ "$PART1" =~ ^[[:alpha:]]+$ ]] && [[ "$PART2" =~ ^[0-9]{2}[0-9]{2}[0-2]{3}[0-9]$ ]]; then
    rm -rf "$filename"
    fi
done
' bash {} +
fi