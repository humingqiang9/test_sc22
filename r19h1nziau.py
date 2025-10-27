import unittest
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager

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

if __name__ == "__main__":
    unittest.main()
