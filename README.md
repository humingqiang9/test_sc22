# Formateador de Nombres en Nim

Este proyecto contiene un programa en Nim que:

1. Toma un nombre y apellido
2. Los formatea con la primera letra mayúscula
3. Genera un nombre de archivo aleatorio
4. Guarda el nombre formateado en ese archivo

## Código fuente

El archivo `format_name.nim` contiene:

- Una función para formatear el nombre completo (`formatFullName`)
- Una función para generar un nombre de archivo aleatorio (`generateRandomFileName`)
- El código principal que procesa el nombre y guarda el resultado en un archivo

## Ejecución

El programa se ejecutó y creó un archivo con nombre aleatorio (por ejemplo `xghhgkedmq.txt`) que contiene el nombre formateado "Juan PÉrez".

## Características del programa

- Utiliza la manipulación de cadenas de Nim con `strutils`
- Implementa generación de nombres aleatorios con `random`
- Demuestra el uso de funciones y manipulación de archivos en Nim