// Замыкание Groovy для фильтрации списка четных чисел
def filterEvenNumbers = { list ->
    return list.findAll { it % 2 == 0 }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterEvenNumbers(numbers)
println "Original list: ${numbers}"
println "Filtered list (even numbers only): ${evenNumbers}"

// Замыкание также можно использовать как функцию фильтрации для других списков
def anotherList = [11, 12, 13, 14, 15, 16]
def filteredAnotherList = filterEvenNumbers(anotherList)
println "Another list: ${anotherList}"
println "Filtered another list (even numbers only): ${filteredAnotherList}"