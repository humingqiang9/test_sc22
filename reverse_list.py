import random
import string


def invertir_lista_y_guardar(lista):
    """
    Invierte una lista y la guarda en un archivo con nombre aleatorio.
    
    Args:
        lista: La lista a invertir
        
    Returns:
        str: El nombre del archivo donde se guardó la lista invertida
    """
    # Invertir la lista
    lista_invertida = lista[::-1]
    
    # Generar nombre aleatorio para el archivo
    nombre_aleatorio = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    nombre_archivo = f"{nombre_aleatorio}.txt"
    
    # Guardar la lista invertida en el archivo
    with open(nombre_archivo, 'w') as f:
        f.write(str(lista_invertida))
    
    return nombre_archivo


# Ejemplo de uso
if __name__ == "__main__":
    lista_original = [1, 2, 3, 4, 5]
    archivo_guardado = invertir_lista_y_guardar(lista_original)
    print(f"Lista original: {lista_original}")
    print(f"Lista invertida guardada en: {archivo_guardado}")
