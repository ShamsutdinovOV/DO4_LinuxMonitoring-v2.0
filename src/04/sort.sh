#!/bin/bash
for i in "1" "2" "3" "4" "5";
do
sort -k4 "$i.log" -o "$i.log"
done
