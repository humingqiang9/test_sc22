#!/usr/bin/env python3
"""
Web scraping script to extract page titles from URLs
"""
import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for url in urls:
        try:
            # Send GET request to the URL
            headers = {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
            }
            response = requests.get(url, headers=headers)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            # Parse the HTML content
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            title = title_tag.get_text().strip() if title_tag else "No title found"
            
            results.append((url, title))
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            results.append((url, f"Error: {e}"))
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            results.append((url, f"Error: {e}"))
    
    return results

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page with HTML
        "https://example.com",
        "https://httpbin.org/json"   # This might not have a title
    ]
    
    print("Scraping page titles...")
    results = scrape_page_titles(urls)
    
    print("\nResults:")
    for url, title in results:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Create a randomly named Python file with the scraping functionality
    random_py_filename = generate_random_filename(".py")
    with open(random_py_filename, 'w', encoding='utf-8') as f:
        f.write("#!/usr/bin/env python3\n")
        f.write('"""\n')
        f.write(f"Randomly generated Python script for scraping page titles\n")
        f.write(f"Generated on: {__import__("datetime").datetime.now()}\n")
        f.write('"""\n')
        f.write("import requests\n")
        f.write("from bs4 import BeautifulSoup\n\n")
        f.write("def get_page_title(url):\n")
        f.write("    \"\"\"Get the title of a webpage\"\"\"\n")
        f.write("    try:\n")
        f.write("        headers = {\n")
        f.write("            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'\n")
        f.write("        }\n")
        f.write("        response = requests.get(url, headers=headers)\n")
        f.write("        response.raise_for_status()\n")
        f.write("        soup = BeautifulSoup(response.content, 'html.parser')\n")
        f.write("        title_tag = soup.find('title')\n")
        f.write("        return title_tag.get_text().strip() if title_tag else 'No title found'\n")
        f.write("    except Exception as e:\n")
        f.write("        return f'Error: {e}'\n\n")
        f.write("# Example usage\n")
        f.write("if __name__ == '__main__':\n")
        f.write("    urls = [\n")
        for url, title in results:
            f.write(f"        '{url}',  # Title: {title}\n")
        f.write("    ]\n")
        f.write("    for url in urls:\n")
        f.write("        title = get_page_title(url)\n")
        f.write("        print(f'URL: {url} -> Title: {title}')\n")
    
    print(f"\nRandom Python script created: {random_py_filename}")

if __name__ == "__main__":
    main()