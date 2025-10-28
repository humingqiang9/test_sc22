#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs using BeautifulSoup
"""
import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape
    
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for url in urls:
        try:
            # Add headers to avoid being blocked by some websites
            headers = {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
            }
            
            response = requests.get(url, headers=headers, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
            
            results.append((url, title))
            print(f"Scraped: {url} -> {title}")
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            results.append((url, f"Error: {e}"))
        except Exception as e:
            print(f"Unexpected error scraping {url}: {e}")
            results.append((url, f"Error: {e}"))
    
    return results

def generate_random_filename(extension=".txt"):
    """
    Generate a random filename
    
    Args:
        extension (str): File extension to use
    
    Returns:
        str: Random filename
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"scraped_titles_{random_string}{extension}"

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page with HTML content
        "https://example.com",
        "https://httpbin.org/json"  # This might not have a title tag
    ]
    
    print("Starting to scrape page titles...")
    results = scrape_page_titles(urls)
    
    # Generate a random filename for the output
    output_filename = generate_random_filename(".txt")
    
    # Save results to file
    with open(output_filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles:\n")
        f.write("="*50 + "\n")
        for url, title in results:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print(f"\nResults saved to {output_filename}")
    
    # Print summary
    print("\nSummary:")
    for url, title in results:
        print(f"- {url}: {title}")

if __name__ == "__main__":
    main()