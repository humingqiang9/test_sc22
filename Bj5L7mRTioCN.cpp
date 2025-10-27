#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <fstream>

int findMax(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty");
    }
    
    int max = arr[0];
    for (size_t i = 1; i < arr.size(); ++i) {
        if (arr[i] > max) {
            max = arr[i];
        }
    }
    return max;
}

int main() {
    // Пример массива
    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 8};
    
    try {
        int max_value = findMax(numbers);
        std::cout << "Максимальное число в массиве: " << max_value << std::endl;
        
        // Создание файла со случайным именем
        std::string filename = "result_" + std::to_string(rand() % 10000) + ".txt";
        std::ofstream file(filename);
        file << "Максимальное число в массиве: " << max_value << std::endl;
        file.close();
        
        std::cout << "Результат сохранен в файл: " << filename << std::endl;
    } catch (const std::exception& e) {
        std::cerr << "Ошибка: " << e.what() << std::endl;
    }
    
    return 0;
}