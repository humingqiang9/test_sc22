/**
 * Функция, которая фильтрует список строк по заданному критерию.
 * В этом примере фильтрация происходит по длине строки (оставляем строки длиной больше 3 символов).
 * 
 * @param strings Список строк для фильтрации
 * @return Отфильтрованный список строк
 */
fun filterStrings(strings: List<String>): List<String> {
    return strings.filter { it.length > 3 }
}

// Пример использования
fun main() {
    val inputStrings = listOf("hi", "hello", "cat", "elephant", "dog", "kotlin")
    val filteredStrings = filterStrings(inputStrings)
    println("Оригинальный список: $inputStrings")
    println("Отфильтрованный список: $filteredStrings")
}