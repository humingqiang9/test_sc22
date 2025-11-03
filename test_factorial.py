import sys
import importlib.util

# Load the randomly named module
spec = importlib.util.spec_from_file_location("factorial_module", "/workspace/4xfnjvn7mx.py")
factorial_module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(factorial_module)

# Test the factorial function
print('5! =', factorial_module.factorial(5))
print('0! =', factorial_module.factorial(0))
print('3! =', factorial_module.factorial(3))
print('7! =', factorial_module.factorial(7))