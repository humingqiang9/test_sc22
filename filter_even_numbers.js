// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

// Function to generate a random filename
function generateRandomFilename(extension = '.txt') {
    const randomString = Math.random().toString(36).substring(2, 15) + Math.random().toString(36).substring(2, 15);
    return randomString + extension;
}

// Function to save filtered even numbers to a randomly named file
function filterAndSaveEvenNumbers(inputArray, fileExtension = '.json') {
    const evenNumbers = filterEvenNumbers(inputArray);
    const randomFilename = generateRandomFilename(fileExtension);
    
    // Convert the array to a string for saving
    const dataToSave = JSON.stringify(evenNumbers, null, 2);
    
    // Write to file using Node.js fs module
    const fs = require('fs');
    fs.writeFileSync(randomFilename, dataToSave);
    
    console.log(`Filtered even numbers saved to: ${randomFilename}`);
    console.log('Even numbers:', evenNumbers);
    
    return randomFilename;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const savedFileName = filterAndSaveEvenNumbers(numbers);

module.exports = {
    filterEvenNumbers,
    filterAndSaveEvenNumbers,
    generateRandomFilename
};