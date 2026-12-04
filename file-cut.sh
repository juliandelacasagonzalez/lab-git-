#!/bin/bash

# Recibe como argumento ($1) el fichero .fastq a cortar
FICHERO=$1

# Calculamos el total de lineas del fichero
LINEAS_TOTAL=$(wc -l < "$FICHERO")

# Como soy alumno08, mantenemos la primera octava parte
LINEAS_CORTE=$((LINEAS_TOTAL / 8))

# Cortamos en un fichero temporal y renombramos al original
head -n "$LINEAS_CORTE" "$FICHERO" > "${FICHERO}.tmp"
mv "${FICHERO}.tmp" "$FICHERO"

echo "Procesado $FICHERO: de $LINEAS_TOTAL a $LINEAS_CORTE lineas."
