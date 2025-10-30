object RandomPatternMatching extends App {
  def matchExample(x: Any): String = x match {
    case 1 => "One"
    case "two" => "Two as string"
    case n: Int if n > 10 => s"Integer greater than 10: $n"
    case n: Int => s"Integer: $n"
    case s: String => s"String: $s"
    case (a, b) => s"Tuple with elements: $a and $b"
    case _ => "Unknown type or value"
  }

  // Ejemplos de uso
  println(matchExample(1))           // "One"
  println(matchExample("two"))       // "Two as string"
  println(matchExample(15))          // "Integer greater than 10: 15"
  println(matchExample(5))           // "Integer: 5"
  println(matchExample("hello"))     // "String: hello"
  println(matchExample((3, "test"))) // "Tuple with elements: 3 and test"
  println(matchExample(true))        // "Unknown type or value"
}