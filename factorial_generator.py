import random
import string
import os

def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

def save_factorial_function():
    """
    Save the factorial function to a randomly named Python file.
    
    Returns:
        str: The name of the file where the function was saved
    """
    # Generate a random filename
    random_name = "factorial_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"
    
    # Content to write to the file
    file_content = '''def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result
'''
    
    # Write the function to the randomly named file
    with open(random_name, 'w') as f:
        f.write(file_content)
    
    print(f"Factorial function saved to: {random_name}")
    return random_name

if __name__ == "__main__":
    # Save the factorial function to a random file
    filename = save_factorial_function()
    
    # Test the function by importing and using it
    import importlib.util
    spec = importlib.util.spec_from_file_location("factorial_module", filename)
    factorial_module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(factorial_module)
    
    # Test the imported function
    test_number = 5
    result = factorial_module.factorial(test_number)
    print(f"Factorial of {test_number} is: {result}")