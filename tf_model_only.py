import tensorflow as tf
import numpy as np
import random

# Generate a random number for the filename
random_num = random.randint(1000, 9999)

# Build a simple linear regression model without compiling to avoid issues
inputs = tf.keras.Input(shape=(1,))
outputs = tf.keras.layers.Dense(1)(inputs)
model = tf.keras.Model(inputs=inputs, outputs=outputs)

# Print model information
print("Model created successfully!")
print(f"Random number used for filename: {random_num}")

# Create a randomly named copy of this script
random_filename = f"linear_regression_model_{random_num}.py"
with open(random_filename, 'w') as f:
    f.write(f'''import tensorflow as tf
import numpy as np
import random

# Randomly generated TensorFlow linear regression model script
# Random number: {random_num}

# Simple linear regression model
inputs = tf.keras.Input(shape=(1,))
outputs = tf.keras.layers.Dense(1)(inputs)
model = tf.keras.Model(inputs=inputs, outputs=outputs)

print("TensorFlow linear regression model created successfully!")
print("Random number used:", {random_num})
''')

print(f"Randomly named script saved as: {random_filename}")