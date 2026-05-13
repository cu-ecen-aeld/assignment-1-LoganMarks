#!/bin/sh


if [ $# -lt 2 ]; then
	echo "\nError: Missing input"
	echo "*** $0  <filesdir> <searchstr> ***\n"
	exit 1	
fi

filesdir=$1

if ! [ -d "$filesdir" ];then
	echo "\n${filesdir} is NOT a directory!\n"
	exit 1
fi

searchstr=$2

X=$(find "${filesdir}" -type f | wc -l)
Y=$(grep -r "${searchstr}" ${filesdir} | wc -l)

echo "\nThe number of files are ${X} and the number of matching lines are ${Y}\n"

