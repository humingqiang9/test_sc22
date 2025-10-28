<?php
// Simple form processing script
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';

    // Validate form data
    $errors = [];
    if (empty($name)) {
        $errors[] = 'Name is required';
    }
    if (empty($email)) {
        $errors[] = 'Email is required';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Invalid email format';
    }
    if (empty($message)) {
        $errors[] = 'Message is required';
    }

    // If no errors, save data to file
    if (empty($errors)) {
        $data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];

        // Save to a data file
        $logFile = 'form_submissions.txt';
        file_put_contents($logFile, json_encode($data) . "\n", FILE_APPEND | LOCK_EX);
        
        echo "Form submitted successfully!";
    } else {
        echo "Errors:\n";
        foreach ($errors as $error) {
            echo "- " . $error . "\n";
        }
    }
} else {
    // Display the form
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
    </head>
    <body>
        <h2>Contact Form</h2>
        <form method="post" action="">
            <p>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message" rows="5" cols="40" required></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>
    <?php
}
?>