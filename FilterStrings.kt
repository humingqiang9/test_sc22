fun filterStrings(list: List<String>, predicate: (String) -> Boolean): List<String> {
    return list.filter(predicate)
}

// Пример использования
fun main() {
    val strings = listOf("hello", "world", "kotlin", "programming", "filter")
    val filtered = filterStrings(strings) { it.length > 5 }
    println("Отфильтрованные строки: $filtered")
}