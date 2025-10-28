object NumberSummer {
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }
  
  // Alternative implementation using fold
  def sumListFold(numbers: List[Int]): Int = {
    numbers.foldLeft(0)(_ + _)
  }
  
  // Example usage
  def main(args: Array[String]): Unit = {
    val numbers = List(1, 2, 3, 4, 5)
    println(s"Sum of $numbers is: ${sumList(numbers)}")
    
    val moreNumbers = List(10, 20, 30)
    println(s"Sum of $moreNumbers is: ${sumList(moreNumbers)}")
  }
}