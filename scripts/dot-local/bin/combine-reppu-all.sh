#!/usr/bin/env bash

FILE1=$1
FILE2=$2
FILE3=$3

if [ -z "$FILE3" ];
then
	echo "Use: $0 <file1> <file2> <file3>"
	exit 1
fi

OUTPUT="all-${FILE1#*-}"

cat "$FILE1" >"$OUTPUT"

tail -n+2 "$FILE2">>"$OUTPUT"
tail -n+2 "$FILE3">>"$OUTPUT"

echo "Created file: $OUTPUT"
