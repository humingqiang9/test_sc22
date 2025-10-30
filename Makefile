# Definir la variable para el nombre del ejecutable
EXECUTABLE_NAME := my_program

# Generar un nombre aleatorio para el archivo
RANDOM_FILE := $(shell mktemp --suffix=.txt)

# Tarea por defecto
all: create_random_file

# Tarea para crear el archivo con nombre aleatorio
create_random_file:
	@echo $(EXECUTABLE_NAME) > $(RANDOM_FILE)
	@echo "Nombre del ejecutable guardado en: $(RANDOM_FILE)"

# Limpiar (opcional)
clean:
	rm -f $(RANDOM_FILE)

.PHONY: all clean create_random_file