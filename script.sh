#!/bin/bash


if [ "${1:-}" = "-d" ] ; then
	if [ -d "/home/EPNro1" ] ; then

		rm -r "/home/EPNro1"
	fi

	pid=$(ps -ef | grep "/home/EPNro1/consolidar.sh" | grep -v grep | awk '{ print $2 }')
	echo "$pid"
	if [ -n "$pid" ] ; then
		kill -9 "$pid"
	fi
	exit
fi


while true; do
echo "opcion 1) crear entorno"
echo "opcion 2) correr proceso"
echo "opcion 3) mostrar listado"
echo "opcion 4) mostrar las 10 notas mas altas"
echo "opcion 5) solicitar nro de padron"
echo "opcion 6) salir"


read -p "Eligi opcion: " op

case $op in
	1)
	mkdir "/home/EPNro1"
	mkdir "/home/EPNro1/entrada"
	mkdir "/home/EPNro1/salida"
	mkdir "/home/EPNro1/procesado"
	cp "consolidar.sh" "/home/EPNro1"
	if [ -z "${FILENAME:-}" ]; then
		read -r -p "Ingresá el nombre del filename " nombre
		export FILENAME="$nombre"
	fi
	echo "Entorno creado"
	echo "FILENAME = $FILENAME"
	;;

	2)
	if [ ! -d "/home/EPNro1" ]; then
		echo "No hay entorno"
		exit
	fi

	if ps -ef | grep "/home/EPNro1/consolidar.sh" | grep -v grep > /dev/null; then
		echo "Consolidar ya existe"
	else
		"/home/EPNro1/consolidar.sh" &
		echo "proceso iniciado"

	fi

	;;

	3)
	if [ -z "${FILENAME:-}" ]; then
		read -r -p "Ingresá el nombre del filename: " nombre
		export FILENAME="$nombre"
	fi

	archivo="/home/EPNro1/salida/$FILENAME.txt"
	if [ ! -f "$archivo" ]; then
		echo "no existe $archivo"
		exit
	fi

	sort -n -k1,1 "$archivo"

	;;

	4)
        if [ -z "${FILENAME:-}" ]; then
                read -r -p "Ingresá el nombre del filename: " nombre
                export FILENAME="$nombre"
        fi

	archivo="/home/EPNro1/salida/$FILENAME.txt"

	if [ ! -f "$archivo" ]; then
		echo "No existe $achivo"
	else
		sort -nr -k5,5 "$archivo" | head -n 10
	fi
	;;

	5)
        if [ -z "${FILENAME:-}" ]; then
                read -r -p "Ingresá el nombre del filename: " nombre
                export FILENAME="$nombre"
        fi

	archivo="/home/EPNro1/salida/$FILENAME.txt"


	if [ ! -f "$archivo" ]; then
		echo "No existe $archivo"
	else
		read -r -p "ingresá el numero de padrón: " padron
		if [ -z "$padron" ]; then
			echo "padron invalido"
			continue
		fi
		res="$(awk -v p="$padron" '$1 == p {print}' "$archivo")"
		if [ -n "$res" ]; then
			echo "$res"
		else
			echo "No se encontró el padron"
		fi
	fi
	;;

	6)
	exit
	;;

esac

done
