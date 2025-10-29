<?php
/**
 * Form Processing Script
 * Handles form submission and saves data
 */

// Function to generate a random filename
function generateRandomFilename($extension = 'php') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Process form data if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $formData = [];
    
    // Process all POST data
    foreach ($_POST as $key => $value) {
        // Sanitize input
        $formData[$key] = htmlspecialchars(strip_tags(trim($value)));
    }
    
    // Save form data to a file
    $dataFile = 'form_submissions.txt';
    $logEntry = date('Y-m-d H:i:s') . " - " . json_encode($formData) . "\n";
    file_put_contents($dataFile, $logEntry, FILE_APPEND | LOCK_EX);
    
    // Prepare response
    $response = [
        'status' => 'success',
        'message' => 'Form submitted successfully!',
        'data' => $formData,
        'timestamp' => date('Y-m-d H:i:s')
    ];
    
    // Output JSON response
    header('Content-Type: application/json');
    echo json_encode($response);
    exit;
} else {
    // Display a simple form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 50px; }
            form { max-width: 500px; margin: 0 auto; }
            input, textarea { width: 100%; padding: 10px; margin: 10px 0; }
            input[type="submit"] { background: #4CAF50; color: white; border: none; cursor: pointer; }
            input[type="submit"]:hover { background: #45a049; }
        </style>
    </head>
    <body>
        <h2>Sample Form</h2>
        <form method="post" action="">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" required>
            
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
            
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5"></textarea>
            
            <input type="submit" value="Submit">
        </form>
    </body>
    </html>
    <?php
}
?>