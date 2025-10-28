// Groovy closure for filtering a list
def filterClosure = { List list, Closure condition ->
    return list.findAll(condition)
}

// Example usage:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Even numbers: ${evenNumbers}"

def words = ["apple", "banana", "cherry", "date", "elderberry"]
def longWords = filterClosure(words) { it.length() > 5 }
println "Words with length > 5: ${longWords}"

def positiveNumbers = filterClosure([-5, -2, 0, 3, 7, -1, 9]) { it > 0 }
println "Positive numbers: ${positiveNumbers}"