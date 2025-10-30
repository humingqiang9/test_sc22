#!/usr/bin/env groovy

// Variables para usar en la interpolación
def name = "Groovy"
def version = 3.0
def date = new Date()
def randomNumber = Math.random()
def calculation = 2 * 3 + 5

// Cadena interpolada simple
println "Welcome to ${name} version ${version}!"
println "Today is ${date}"
println "Random number: ${randomNumber}"
println "Calculation result: ${calculation}"

// Interpolación con expresiones complejas
def person = [name: "John", age: 30]
println "Person info: ${person.name} is ${person.age} years old"

// Interpolación dentro de colecciones
def items = ["apple", "banana", "cherry"]
println "We have ${items.size()} items: ${items.join(', ')}"

// Interpolación con métodos
def message = "hello world"
println "Capitalized: ${message.capitalize()}"
println "Reversed: ${message.reverse()}"

// Interpolación con operaciones matemáticas
def a = 10
def b = 20
println "Sum of ${a} and ${b} is ${a + b}"