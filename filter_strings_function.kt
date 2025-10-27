/**
 * Функция для фильтрации списка строк.
 * Оставляет только строки с длиной больше 3 символов.
 */
fun filterStrings(inputList: List<String>): List<String> {
    return inputList.filter { it.length > 3 }
}

// Пример использования
fun main() {
    val strings = listOf("hello", "hi", "world", "kotlin", "a", "programming")
    val filtered = filterStrings(strings)
    println("Отфильтрованный список: $filtered")
}