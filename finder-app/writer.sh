#!/bin/sh


if [ "$#" -lt 2 ];then
	echo "\nError: Missing input."
	echo "*** $0 <writefile> <writestr> ***\n"
	exit 1
fi

writefile=$1
writestr=$2

dirpath="${writefile%/*}"

mkdir -p "${dirpath}"

p_created=$?

if ! [ p_created ];then 
	echo "\nError: Could not create directory path '${dirpath}'.\n"
	exit 1
fi

touch "${writefile}"

t_created=$?

if ! [ t_created  ];then
	echo "\nError: Could not create file.\n"
	exit 1
fi

echo "${writestr}" > "${writefile}"

w_created=$?

if ! [ w_created ];then
	echo "\nError: Could not write to file '${writefile}'.\n"
	exit 1
fi
