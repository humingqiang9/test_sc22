// Ejemplo de uso del tipo Option en F# para manejar valores nulos

// Definición de una función que puede devolver un valor o nada
let dividir a b =
    if b <> 0 then
        Some (a / b)
    else
        None

// Uso del tipo Option
let resultado1 = dividir 10 2  // Some 5
let resultado2 = dividir 10 0  // None

// Patrón de coincidencia con opciones
let mostrarResultado opcion =
    match opcion with
    | Some valor -> printfn "El resultado es: %d" valor
    | None -> printfn "No hay resultado disponible"

// Ejemplo con valores de cadena
let obtenerNombre id =
    match id with
    | 1 -> Some "Juan"
    | 2 -> Some "María"
    | 3 -> Some "Pedro"
    | _ -> None

// Mostrar resultados
mostrarResultado resultado1  // Imprime: El resultado es: 5
mostrarResultado resultado2  // Imprime: No hay resultado disponible

match obtenerNombre 2 with
| Some nombre -> printfn "Hola, %s!" nombre
| None -> printfn "Nombre no encontrado"

match obtenerNombre 5 with
| Some nombre -> printfn "Hola, %s!" nombre
| None -> printfn "Nombre no encontrado"