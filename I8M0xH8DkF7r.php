<?php
// PHP Form Processing Script
// Generated with random filename

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Function to sanitize input data
    function sanitize_input($data) {
        $data = trim($data);
        $data = stripslashes($data);
        $data = htmlspecialchars($data);
        return $data;
    }
    
    // Process form data
    $name = $email = $message = "";
    $name_err = $email_err = $message_err = "";
    
    // Validate and sanitize name
    if (empty($_POST["name"])) {
        $name_err = "Name is required";
    } else {
        $name = sanitize_input($_POST["name"]);
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $name_err = "Only letters and white space allowed";
        }
    }
    
    // Validate and sanitize email
    if (empty($_POST["email"])) {
        $email_err = "Email is required";
    } else {
        $email = sanitize_input($_POST["email"]);
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $email_err = "Invalid email format";
        }
    }
    
    // Validate and sanitize message
    if (empty($_POST["message"])) {
        $message_err = "Message is required";
    } else {
        $message = sanitize_input($_POST["message"]);
    }
    
    // If no errors, process the form
    if (empty($name_err) && empty($email_err) && empty($message_err)) {
        
        // Here you could save to database, send email, etc.
        // For this example, we'll just save to a text file
        
        $form_data = array(
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        );
        
        // Save form data to a file
        $data_file = fopen("form_submissions.txt", "a");
        if ($data_file) {
            fwrite($data_file, json_encode($form_data) . "\n");
            fclose($data_file);
        }
        
        // Success message
        $success_message = "Form submitted successfully!";
    }
}

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Processing Example</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
        .error { color: red; }
        .success { color: green; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], input[type="email"], textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        textarea { height: 100px; }
        input[type="submit"] { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        input[type="submit"]:hover { background-color: #45a049; }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if (isset($success_message)): ?>
        <div class="success"><?php echo $success_message; ?></div>
    <?php endif; ?>
    
    <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($name) ? $name : ''; ?>">
            <span class="error"><?php echo isset($name_err) ? $name_err : ''; ?></span>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($email) ? $email : ''; ?>">
            <span class="error"><?php echo isset($email_err) ? $email_err : ''; ?></span>
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message"><?php echo isset($message) ? $message : ''; ?></textarea>
            <span class="error"><?php echo isset($message_err) ? $message_err : ''; ?></span>
        </div>
        
        <input type="submit" value="Submit">
    </form>
    
    <h2>Form Processing Information</h2>
    <p>This script demonstrates:</p>
    <ul>
        <li>Form validation</li>
        <li>Input sanitization</li>
        <li>Data processing</li>
        <li>File-based data storage</li>
    </ul>
</body>
</html>