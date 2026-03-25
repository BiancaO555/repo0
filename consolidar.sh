#!/usr/bin/env bash


if [ -z "${FILENAME:-}" ]; then
	echo "FILENAME no esta definida"
	exit
fi


touch "/home/EPNro1/salida/$FILENAME.txt"

while true; do
	for archivo in "/home/EPNro1/entrada"/*.txt; do
		if [ ! -e "$archivo" ]; then
			sleep 2
			continue
		fi

		cat "$archivo" >> "/home/EPNro1/salida/$FILENAME.txt"
		mv "$archivo" "/home/EPNro1/procesado"
	done
	sleep 2
done

