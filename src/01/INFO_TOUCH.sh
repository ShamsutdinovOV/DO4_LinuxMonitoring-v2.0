#!/bin/bash

find "$DIR" -exec bash -c '
  for filename; do
    size=$(du -sh "$filename" | cut -f1)
    time=$(ls -ld "$filename" | awk "{print \$6, \$7, \$8}")
    echo "$filename, $time, $size"
  done
' _ {} + | sed '1d' > info.txt
rm 1.txt 2.txt 3.txt