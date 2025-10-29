<?php
// PHP script to handle form processing

// Generate a random filename for saving
function generateRandomFilename($extension = 'php') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Process form data if form was submitted
if ($_POST) {
    // Validate and sanitize input data
    $formData = array();
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars(trim($value));
    }
    
    // Example: Save form data to a file
    $filename = 'form_data_' . date('Y-m-d') . '.txt';
    $data = "Form submission at " . date('Y-m-d H:i:s') . "\n";
    foreach ($formData as $key => $value) {
        $data .= "$key: $value\n";
    }
    $data .= "---\n\n";
    
    file_put_contents($filename, $data, FILE_APPEND | LOCK_EX);
    
    echo "<h2>Form submitted successfully!</h2>";
    echo "<p>Thank you for your submission.</p>";
    echo "<p>Saved data: <pre>" . print_r($formData, true) . "</pre></p>";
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
                <textarea id="message" name="message" rows="5" required></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>
    <?php
}

// Generate a random filename and save this script with that name
$randomFilename = generateRandomFilename('php');
$scriptContent = file_get_contents(__FILE__);
file_put_contents($randomFilename, $scriptContent);

echo "<p>Script saved with random filename: $randomFilename</p>";
?>