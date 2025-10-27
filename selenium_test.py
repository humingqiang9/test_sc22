import unittest
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
import random
import string

class GoogleTest(unittest.TestCase):
    def setUp(self):
        """Set up the Chrome driver with webdriver-manager"""
        service = Service(ChromeDriverManager().install())
        self.driver = webdriver.Chrome(service=service)
        self.driver.implicitly_wait(10)

    def test_open_google(self):
        """Test that opens Google and verifies the page loaded"""
        driver = self.driver
        driver.get("https://www.google.com")
        
        # Verify we're on the Google page by checking for the search box
        search_box = driver.find_element(By.NAME, "q")
        self.assertIsNotNone(search_box)
        
        print("Successfully opened Google and found the search box!")

    def tearDown(self):
        """Close the browser after the test"""
        self.driver.quit()

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('import unittest\n')
        f.write('from selenium import webdriver\n')
        f.write('from selenium.webdriver.common.by import By\n')
        f.write('from selenium.webdriver.chrome.service import Service\n')
        f.write('from webdriver_manager.chrome import ChromeDriverManager\n')
        f.write('import random\n')
        f.write('import string\n\n')
        f.write('class GoogleTest(unittest.TestCase):\n')
        f.write('    def setUp(self):\n')
        f.write('        """Set up the Chrome driver with webdriver-manager"""\n')
        f.write('        service = Service(ChromeDriverManager().install())\n')
        f.write('        self.driver = webdriver.Chrome(service=service)\n')
        f.write('        self.driver.implicitly_wait(10)\n\n')
        f.write('    def test_open_google(self):\n')
        f.write('        """Test that opens Google and verifies the page loaded"""\n')
        f.write('        driver = self.driver\n')
        f.write('        driver.get("https://www.google.com")\n\n')
        f.write('        # Verify we\'re on the Google page by checking for the search box\n')
        f.write('        search_box = driver.find_element(By.NAME, "q")\n')
        f.write('        self.assertIsNotNone(search_box)\n\n')
        f.write('        print("Successfully opened Google and found the search box!")\n\n')
        f.write('    def tearDown(self):\n')
        f.write('        """Close the browser after the test"""\n')
        f.write('        self.driver.quit()\n\n')
        f.write('if __name__ == "__main__":\n')
        f.write('    unittest.main()\n')
    
    print(f"Test saved to: {random_filename}")
    
    # Run the test
    unittest.main()