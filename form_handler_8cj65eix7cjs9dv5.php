<?php
/**
 * Form Processing Script
 * Handles form submission and processes the data
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Check if the request method is POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Sanitize and collect form data
    $formData = [];
    
    foreach ($_POST as $key => $value) {
        // Sanitize input data
        $formData[$key] = htmlspecialchars(trim($value), ENT_QUOTES, 'UTF-8');
    }
    
    // Process the form data
    echo "<!DOCTYPE html>\n";
    echo "<html lang=\"en\">\n<head>\n";
    echo "<meta charset=\"UTF-8\">\n";
    echo "<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n";
    echo "<title>Form Processing Result</title>\n";
    echo "<style>\n";
    echo "body { font-family: Arial, sans-serif; margin: 40px; }\n";
    echo ".result { background-color: #f5f5f5; padding: 20px; border-radius: 5px; }\n";
    echo "</style>\n";
    echo "</head>\n<body>\n";
    
    echo "<h1>Form Submission Result</h1>\n";
    echo "<div class=\"result\">\n";
    echo "<h2>Received Data:</h2>\n";
    echo "<ul>\n";
    
    foreach ($formData as $key => $value) {
        echo "<li><strong>" . htmlspecialchars($key, ENT_QUOTES, 'UTF-8') . ":</strong> " . $value . "</li>\n";
    }
    
    echo "</ul>\n";
    echo "</div>\n";
    
    // Example: Save form data to a file
    $logData = date('Y-m-d H:i:s') . " - Form submission: " . json_encode($formData) . "\n";
    file_put_contents('form_submissions.log', $logData, FILE_APPEND | LOCK_EX);
    
    echo "<p><a href=\"javascript:history.back()\">Go back to form</a></p>";
    echo "</body>\n</html>\n";
} else {
    // If not a POST request, show a simple form for testing
    echo "<!DOCTYPE html>\n";
    echo "<html lang=\"en\">\n<head>\n";
    echo "<meta charset=\"UTF-8\">\n";
    echo "<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n";
    echo "<title>Test Form</title>\n";
    echo "</head>\n<body>\n";
    echo "<h1>Test Form</h1>\n";
    echo "<form method=\"POST\" action=\"" . $_SERVER['PHP_SELF'] . "\">\n";
    echo "<p><label for=\"name\">Name:</label><br>\n";
    echo "<input type=\"text\" id=\"name\" name=\"name\" required></p>\n";
    echo "<p><label for=\"email\">Email:</label><br>\n";
    echo "<input type=\"email\" id=\"email\" name=\"email\" required></p>\n";
    echo "<p><label for=\"message\">Message:</label><br>\n";
    echo "<textarea id=\"message\" name=\"message\" rows=\"4\" cols=\"50\"></textarea></p>\n";
    echo "<p><input type=\"submit\" value=\"Submit\"></p>\n";
    echo "</form>\n";
    echo "</body>\n</html>\n";
}
?>