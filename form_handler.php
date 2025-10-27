<?php
// Form processing script
// This script handles form data and saves it to a file with a random name

if ($_POST) {
    // Generate a random filename
    $random_filename = 'form_data_' . uniqid() . '.txt';
    
    // Prepare the data to save
    $data = "Form submission received at: " . date('Y-m-d H:i:s') . "\n";
    $data .= "POST data:\n";
    foreach ($_POST as $key => $value) {
        $data .= "$key: " . (is_array($value) ? implode(', ', $value) : $value) . "\n";
    }
    $data .= str_repeat('-', 50) . "\n\n";
    
    // Save the data to the randomly named file
    file_put_contents($random_filename, $data, FILE_APPEND | LOCK_EX);
    
    echo "Form data saved to: $random_filename";
} else {
    // Display a simple form for testing
    echo '<form method="POST" action="">
        <label for="name">Name:</label>
        <input type="text" id="name" name="name" required><br><br>
        
        <label for="email">Email:</label>
        <input type="email" id="email" name="email" required><br><br>
        
        <label for="message">Message:</label>
        <textarea id="message" name="message"></textarea><br><br>
        
        <input type="submit" value="Submit">
    </form>';
}
?>