<?php
/**
 * Form Processing Script
 * Handles form submissions and saves data
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define allowed methods
$allowed_methods = ['GET', 'POST'];

// Check if the request method is allowed
if (!in_array($_SERVER['REQUEST_METHOD'], $allowed_methods)) {
    http_response_code(405);
    echo "Method not allowed";
    exit;
}

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Process form if method is POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Initialize variables
    $name = $email = $message = "";
    $nameErr = $emailErr = $messageErr = "";
    $hasErrors = false;
    
    // Validate and sanitize name
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
        $hasErrors = true;
    } else {
        $name = sanitizeInput($_POST["name"]);
        // Check if name only contains letters and whitespace
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters and white space allowed";
            $hasErrors = true;
        }
    }
    
    // Validate and sanitize email
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
        $hasErrors = true;
    } else {
        $email = sanitizeInput($_POST["email"]);
        // Check if email is well-formed
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
            $hasErrors = true;
        }
    }
    
    // Validate and sanitize message
    if (empty($_POST["message"])) {
        $messageErr = "Message is required";
        $hasErrors = true;
    } else {
        $message = sanitizeInput($_POST["message"]);
    }
    
    // If no errors, process the form
    if (!$hasErrors) {
        // Save form data to a file (or database in a real application)
        $data = array(
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        );
        
        // Convert to JSON format
        $json_data = json_encode($data, JSON_PRETTY_PRINT);
        
        // Save to file
        $filename = 'form_submissions.json';
        $existing_data = array();
        
        // Read existing data if file exists
        if (file_exists($filename)) {
            $existing_json = file_get_contents($filename);
            $existing_data = json_decode($existing_json, true);
            if (!$existing_data) {
                $existing_data = array();
            }
        }
        
        // Append new data
        $existing_data[] = $data;
        
        // Write updated data back to file
        file_put_contents($filename, json_encode($existing_data, JSON_PRETTY_PRINT));
        
        // Success message
        $success_msg = "Form submitted successfully!";
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 0 auto;
            padding: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input[type="text"], input[type="email"], textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        textarea {
            height: 100px;
        }
        .error {
            color: red;
            font-size: 0.9em;
        }
        .success {
            color: green;
            font-weight: bold;
        }
        .submit-btn {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .submit-btn:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if (isset($success_msg)): ?>
        <p class="success"><?php echo $success_msg; ?></p>
    <?php endif; ?>
    
    <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($name) ? $name : ''; ?>">
            <span class="error"><?php echo isset($nameErr) ? $nameErr : ''; ?></span>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($email) ? $email : ''; ?>">
            <span class="error"><?php echo isset($emailErr) ? $emailErr : ''; ?></span>
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message"><?php echo isset($message) ? $message : ''; ?></textarea>
            <span class="error"><?php echo isset($messageErr) ? $messageErr : ''; ?></span>
        </div>
        
        <button type="submit" class="submit-btn">Submit</button>
    </form>
    
    <h2>Form Processing Information</h2>
    <p>This script handles form submissions with validation and sanitization. Submitted data is stored in a JSON file.</p>
    <p>Features included:</p>
    <ul>
        <li>Input validation and sanitization</li>
        <li>Proper error handling</li>
        <li>Data storage in JSON format</li>
        <li>Security measures against XSS</li>
        <li>Responsive HTML form</li>
    </ul>
</body>
</html>