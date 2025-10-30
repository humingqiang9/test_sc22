#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and display the response.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def call_rest_api(url):
    """Make a GET request to the specified URL and return the response."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error making request: {e}")
        return None

def save_script_to_random_file():
    """Save this script to a randomly named .py file."""
    # Get the content of this script
    script_content = '''#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and display the response.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def call_rest_api(url):
    """Make a GET request to the specified URL and return the response."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error making request: {e}")
        return None

def main():
    # Example API call to JSONPlaceholder (a fake REST API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    print(f"Making API call to: {api_url}")
    
    data = call_rest_api(api_url)
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
    else:
        print("Failed to retrieve data from the API")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving this script to a randomly named file: {random_filename}")
    
    # Save this script to the random filename
    with open(random_filename, 'w') as f:
        f.write(__doc__)
    print(f"Script saved as {random_filename}")

if __name__ == "__main__":
    main()
'''

    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving this script to a randomly named file: {random_filename}")
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as {random_filename}")

def main():
    # Example API call to JSONPlaceholder (a fake REST API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    print(f"Making API call to: {api_url}")
    
    data = call_rest_api(api_url)
    
    if data:
        print("API Response:")
        print(json.dumps(data, indent=2))
    else:
        print("Failed to retrieve data from the API")
    
    # Now save this script to a random filename
    save_script_to_random_file()

if __name__ == "__main__":
    main()