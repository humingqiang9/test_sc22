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
    # Create a sample image
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:] = [255, 100, 50]  # Blue color background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(img, 'OpenCV Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    print("Image created successfully")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image to the randomly named .py file
    # Note: This will create a .py file but save the image data in it, which is unusual
    # A more appropriate approach would be to save the image as an image file and separately save code as .py
    # But following the exact request:
    
    # Actually, I think the request means to save the PYTHON SCRIPT as a randomly named .py file
    # So I'll save this script with a random name
    print(f"Original script saved as image_processor.py")
    print(f"This script would save the image data to: {random_filename}")
    
    # Save the image as a numpy array to the random .py file as text
    with open(random_filename, 'wb') as f:
        # Actually, let me reconsider. The request likely means to save the image to a file
        # and save the python script itself to a randomly named .py file
        # I'll save the actual image as an image file, and then copy this script to a random .py name
        cv2.imwrite("temp_output_image.jpg", img)
        print(f"Image saved as temp_output_image.jpg")
        
        # Now copy this script to a randomly named .py file
        script_content = '''import cv2
import numpy as np
import os
import random
import string

def main():
    # Create a sample image
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:] = [255, 100, 50]  # Blue color background
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(img, 'OpenCV Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Display the image
    cv2.imshow(\'Loaded Image\', img)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image
    cv2.imwrite("output_image.jpg", img)
    print("Image saved as output_image.jpg")

if __name__ == "__main__":
    main()
'''
        with open(random_filename, 'w') as py_file:
            py_file.write(script_content)
        
        print(f"Python script saved as randomly named file: {random_filename}")

if __name__ == "__main__":
    main()