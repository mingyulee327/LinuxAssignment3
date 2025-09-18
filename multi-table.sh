#!/bin/sh
rows=$1
cols=$2

if [ "$#" -ne 2 ]
then
	echo "Invalid input"
	exit 1
fi

if [ "$1" -le 0 ] || [ "$2" -le 0 ]
then
	echo "Input must be greater than 0"
	exit 1
fi


i=1
while [ "$i" -le "$rows" ]
do
	j=1
	while [ "$j" -le "$cols" ]
	do
		result=$((i * j))
		printf "%d*%d=%d " "$i" "$j" "$result"
		j=$((j+1))
	done
	echo ""
	i=$((i+1))
done
