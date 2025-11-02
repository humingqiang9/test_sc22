import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Try to load an image - using a common default image name, or create a blank one if it doesn't exist
    image_path = "sample_image.jpg"
    
    # Create a sample image if it doesn't exist for demonstration
    if not os.path.exists(image_path):
        print("Sample image not found, creating a sample image...")
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 100]  # Blue color background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
        cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(image_path, sample_img)
        print(f"Created sample image: {image_path}")
    
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Could not load image from {image_path}")
        return
    
    # Check if we're in a GUI environment to display the image
    display_env = os.environ.get('DISPLAY')
    if display_env:
        # GUI environment might be available
        try:
            cv2.imshow('Loaded Image', img)
            print("Displaying image. Press any key in the image window to continue...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except:
            # No GUI available, save the loaded image to a file instead
            print("No GUI environment detected. Saving the loaded image instead of displaying...")
            output_path = "output_displayed_image.jpg"
            cv2.imwrite(output_path, img)
            print(f"Image saved as {output_path}")
    else:
        # No GUI environment, save the loaded image to a file instead
        print("No GUI environment detected. Saving the loaded image instead of displaying...")
        output_path = "output_displayed_image.jpg"
        cv2.imwrite(output_path, img)
        print(f"Image saved as {output_path}")
    
    # Save this script to a randomly named .py file
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    main()