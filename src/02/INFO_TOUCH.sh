#!/bin/bash

find find "$PATH_RANDOM/${DIRNAME}_$TIME" -type f -exec bash -c '
  for filename; do
    size=$(du -sh "$filename" | cut -f1)
    time=$(ls -ld "$filename" | awk "{print \$6, \$7, \$8}")
    echo "$filename, $time, $size"
  done
' _ {} + | sed '1d' >> info.log

