#!/usr/bin/env groovy

// Define a closure to manipulate collections
def collectionProcessor = { collection, operation ->
    switch (operation) {
        case 'square':
            return collection.collect { it * it }
        case 'even':
            return collection.findAll { it % 2 == 0 }
        case 'sum':
            return collection.sum()
        case 'double':
            return collection.collect { it * 2 }
        case 'filterPositive':
            return collection.findAll { it > 0 }
        default:
            return collection
    }
}

// Example usage of the closure
def numbers = [1, 2, 3, 4, 5, -2, 0, 8]

println "Original collection: ${numbers}"
println "Squared: ${collectionProcessor(numbers, 'square')}"
println "Even numbers only: ${collectionProcessor(numbers, 'even')}"
println "Doubled: ${collectionProcessor(numbers, 'double')}"
println "Positive numbers only: ${collectionProcessor(numbers, 'filterPositive')}"
println "Sum: ${collectionProcessor(numbers, 'sum')}"

// More advanced example with strings
def words = ['Groovy', 'Closure', 'Collection', 'Manipulation', 'Example']

println "\nOriginal words: ${words}"
println "Words in uppercase: ${words.collect { it.toUpperCase() }}"
println "Words with length > 6: ${words.findAll { it.length() > 6 }}"
println "Length of each word: ${words.collect { it.length() }}"

// Using Groovy's built-in collection methods with closures
def filteredAndTransformed = numbers
    .findAll { it > 0 }  // Filter positive numbers
    .collect { it * 2 }  // Double them
    .sort()             // Sort them

println "\nPositive numbers doubled and sorted: ${filteredAndTransformed}"