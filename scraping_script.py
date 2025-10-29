#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(url):
    """
    Scrapes page titles from a given URL.
    
    Args:
        url (str): The URL to scrape
    
    Returns:
        list: A list of page titles found on the page
    """
    try:
        # Send GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find all title tags
        titles = []
        title_tag = soup.find('title')
        if title_tag:
            titles.append(title_tag.get_text().strip())
        
        # Find other heading tags that might contain titles
        for heading in soup.find_all(['h1', 'h2', 'h3', 'h4', 'h5', 'h6']):
            title_text = heading.get_text().strip()
            if title_text:
                titles.append(title_text)
        
        return titles
    
    except requests.exceptions.RequestException as e:
        print(f"Error fetching the URL: {e}")
        return []
    except Exception as e:
        print(f"An error occurred: {e}")
        return []

def generate_random_filename(extension=".py"):
    """
    Generates a random filename with the given extension.
    
    Args:
        extension (str): File extension (default is ".py")
    
    Returns:
        str: Randomly generated filename
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{random_string}{extension}"

def main():
    # Example usage
    url = input("Enter the URL to scrape page titles from: ").strip()
    
    if not url:
        print("No URL provided. Using example.com as default.")
        url = "https://example.com"
    
    # Ensure the URL has a scheme
    if not url.startswith(('http://', 'https://')):
        url = 'https://' + url
    
    print(f"Scraping page titles from {url}...")
    titles = scrape_page_titles(url)
    
    if titles:
        print("\nFound the following titles:")
        for i, title in enumerate(titles, 1):
            print(f"{i}. {title}")
    else:
        print("No titles found or error occurred.")
    
    # Generate a random filename and save results
    random_filename = generate_random_filename(".txt")
    try:
        with open(random_filename, 'w', encoding='utf-8') as f:
            f.write(f"Titles scraped from {url}\n")
            f.write("="*50 + "\n")
            for i, title in enumerate(titles, 1):
                f.write(f"{i}. {title}\n")
        print(f"\nResults saved to {random_filename}")
    except Exception as e:
        print(f"Error saving results: {e}")

if __name__ == "__main__":
    main()