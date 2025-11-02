<?php
// Database connection script
// Configuration variables
$host = 'localhost'; // Change this to your MySQL host
$username = 'your_username'; // Change this to your MySQL username
$password = 'your_password'; // Change this to your MySQL password
$database = 'your_database'; // Change this to your database name

try {
    // Create a new PDO instance
    $pdo = new PDO("mysql:host=$host;dbname=$database", $username, $password);
    
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    echo "Connected successfully to MySQL database!";
    
    // Optional: Perform a simple query to test the connection
    $result = $pdo->query("SELECT VERSION()");
    $version = $result->fetch();
    echo "\nMySQL Server Version: " . $version[0];
    
} catch(PDOException $e) {
    // Handle connection errors
    echo "Connection failed: " . $e->getMessage();
}

// Close the connection
$pdo = null;
?>