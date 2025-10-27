from selenium import webdriver
from selenium.webdriver.common.by import By
import time

def test_open_google():
    # Initialize the Chrome driver
    driver = webdriver.Chrome()
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to see the page
        time.sleep(3)
        
        # Verify that the page title contains "Google"
        assert "Google" in driver.title
        
        print("Test passed: Successfully opened Google")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    test_open_google()
