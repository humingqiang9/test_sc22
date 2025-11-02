#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a list of URLs using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    """
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching {url}: {str(e)}"
    except Exception as e:
        return f"Error processing {url}: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
    
    return results

def save_results_to_file(results, filename):
    """
    Save the scraping results to a text file
    """
    with open(filename, 'w', encoding='utf-8') as f:
        for url, title in results.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")

def generate_random_filename():
    """
    Generate a random filename for the output
    """
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(8))
    return f"scraped_titles_{random_string}.txt"

if __name__ == "__main__":
    # Example URLs to scrape - replace with your own URLs
    urls_to_scrape = [
        "https://httpbin.org/html",  # A test page
        "https://example.com",       # Another test page
        # Add more URLs as needed
    ]
    
    print("Starting to scrape page titles...\n")
    
    # Scrape the titles
    scraped_results = scrape_multiple_pages(urls_to_scrape)
    
    # Generate a random filename for output
    output_filename = generate_random_filename()
    
    # Save results to file
    save_results_to_file(scraped_results, output_filename)
    
    print(f"Scraping completed! Results saved to {output_filename}")
    
    # Print summary
    print("\nSummary:")
    for url, title in scraped_results.items():
        print(f"- {url}: {title}")