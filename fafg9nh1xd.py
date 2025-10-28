#!/usr/bin/env python3
"""
Randomly generated Python script for scraping page titles
Generated on: 2025-10-28 16:52:11.056265
"""
import requests
from bs4 import BeautifulSoup

def get_page_title(url):
    """Get the title of a webpage"""
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        return title_tag.get_text().strip() if title_tag else 'No title found'
    except Exception as e:
        return f'Error: {e}'

# Example usage
if __name__ == '__main__':
    urls = [
        'https://httpbin.org/html',  # Title: No title found
        'https://example.com',  # Title: Example Domain
        'https://httpbin.org/json',  # Title: No title found
    ]
    for url in urls:
        title = get_page_title(url)
        print(f'URL: {url} -> Title: {title}')
