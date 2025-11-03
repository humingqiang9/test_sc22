#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

std::string generateRandomFileName() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    int length = 10; // Length of random filename
    std::string result = "";
    
    for (int i = 0; i < length; ++i) {
        result += charset[dis(gen)];
    }
    
    result += ".txt"; // Add file extension
    return result;
}

int findMaxInArray(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty");
    }
    
    int max_val = arr[0];
    for (int i = 1; i < arr.size(); ++i) {
        if (arr[i] > max_val) {
            max_val = arr[i];
        }
    }
    return max_val;
}

int main() {
    // Example array - you can modify this as needed
    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 8, 4, 6, 10, -2, 15, 12};
    
    std::cout << "Array elements: ";
    for (int num : numbers) {
        std::cout << num << " ";
    }
    std::cout << std::endl;
    
    try {
        int max_number = findMaxInArray(numbers);
        std::cout << "Maximum number in the array: " << max_number << std::endl;
        
        std::string filename = generateRandomFileName();
        std::ofstream file(filename);
        
        if (file.is_open()) {
            file << "Maximum number in the array: " << max_number << std::endl;
            file << "Array elements: ";
            for (size_t i = 0; i < numbers.size(); ++i) {
                file << numbers[i];
                if (i < numbers.size() - 1) {
                    file << " ";
                }
            }
            file << std::endl;
            file.close();
            std::cout << "Result saved to file: " << filename << std::endl;
        } else {
            std::cerr << "Could not open file for writing: " << filename << std::endl;
            return 1;
        }
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}