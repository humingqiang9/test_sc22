import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.jpg"

def main():
    # Create a sample image if no image is available
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue color background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'Sample Image', (70, 280), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.5, (255, 255, 255), 1)
    
    # Save the sample image
    original_filename = "sample_image.jpg"
    cv2.imwrite(original_filename, sample_image)
    print(f"Created sample image: {original_filename}")
    
    # Load the image
    img = cv2.imread(original_filename)
    
    if img is None:
        print("Error: Could not load image")
        return
    
    print(f"Image loaded successfully. Shape: {img.shape}")
    
    print("Image loaded successfully (skipping display in headless environment)")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename()
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Error: Could not save image")

if __name__ == "__main__":
    main()