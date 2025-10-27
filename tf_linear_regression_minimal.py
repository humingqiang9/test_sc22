import tensorflow as tf
import numpy as np
import random

# Set random seed for reproducibility
random_seed = random.randint(1, 10000)

# Build a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error'
)

# Print model summary
print("Model Summary:")
model.summary()

print(f"Model created successfully with random seed: {random_seed}")

# Create a randomly named copy of this script
random_filename = f"linear_regression_{random_seed}.py"
with open(random_filename, 'w') as f:
    f.write(f'''import tensorflow as tf
import numpy as np
import random

# This is a randomly generated file with seed: {random_seed}

# Simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

model.compile(optimizer=''adam'', loss=''mean_squared_error'')

print("Linear regression model created successfully!")
print("Random seed used:", {random_seed})
''')

print(f"\\nRandomly named script saved as: {random_filename}")