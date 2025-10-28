// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number' || !Number.isInteger(num)) {
            throw new Error('Array must contain only integers');
        }
        return num % 2 === 0;
    });
}

// Function to generate a random filename
function generateRandomFilename(extension = '.txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + extension;
}

// Function to save even numbers to a randomly named file
function saveEvenNumbersToFile(inputArray, outputDir = '/workspace') {
    try {
        const evenNumbers = filterEvenNumbers(inputArray);
        const randomFilename = generateRandomFilename('.json');
        const filePath = `${outputDir}/${randomFilename}`;
        
        const fs = require('fs');
        fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
        
        console.log(`Even numbers saved to file: ${filePath}`);
        console.log('Filtered even numbers:', evenNumbers);
        
        return filePath;
    } catch (error) {
        console.error('Error:', error.message);
        throw error;
    }
}

// Example usage
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const savedFilePath = saveEvenNumbersToFile(sampleArray);

module.exports = {
    filterEvenNumbers,
    saveEvenNumbersToFile,
    generateRandomFilename
};