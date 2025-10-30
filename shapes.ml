(* Definición de un tipo algebraico en OCaml para representar formas *)
type shape =
  | Circle of float          (* círculo con radio *)
  | Square of float          (* cuadrado con lado *)
  | Rectangle of float * float (* rectángulo con ancho y alto *)
  | Triangle of float * float * float (* triángulo con tres lados *)
;;

(* Ejemplos de uso *)
let circle1 = Circle 5.0;;
let square1 = Square 4.0;;
let rectangle1 = Rectangle (3.0, 6.0);;
let triangle1 = Triangle (3.0, 4.0, 5.0);;