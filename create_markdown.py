#!/usr/bin/env python3
import random
import string

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f'{random_name}.md'

# Create markdown content with links and images
content = '''# Sample Markdown File

This is a sample markdown file with links and images.

## Links
- [Google](https://www.google.com)
- [GitHub](https://github.com)
- [Python Official Website](https://www.python.org)

## Images
Here is an image placeholder (since we don't have actual image files in workspace):
![Sample Image](https://via.placeholder.com/150)

And another one:
![Another Sample](https://via.placeholder.com/300x200)

## More Content
This file demonstrates various markdown features including:
- [External Link](https://example.com)
- Inline ![icon](https://via.placeholder.com/16) images
- [Internal reference](#links)
'''

with open(filename, 'w') as f:
    f.write(content)

print(f'Created file: {filename}')