import tensorflow as tf
import numpy as np
import random

# Generate a random number for the filename
random_num = random.randint(1000, 9999)

# Build a simple linear regression model using the functional API to avoid issues
inputs = tf.keras.Input(shape=(1,))
outputs = tf.keras.layers.Dense(1)(inputs)
model = tf.keras.Model(inputs=inputs, outputs=outputs)

# Compile the model
model.compile(optimizer='sgd', loss='mse')

# Print model summary
print("Model Summary:")
model.summary()

print(f"TensorFlow linear regression model created successfully!")
print(f"Using random number for file name: {random_num}")

# Save this script with a random name
random_filename = f"tf_linear_model_{random_num}.py"
with open(random_filename, 'w') as f:
    f.write(f'''import tensorflow as tf
import numpy as np
import random

# This is a randomly generated TensorFlow script
# Random number used: {random_num}

# Simple linear regression model
inputs = tf.keras.Input(shape=(1,))
outputs = tf.keras.layers.Dense(1)(inputs)
model = tf.keras.Model(inputs=inputs, outputs=outputs)

model.compile(optimizer=''sgd'', loss=''mse'')

print("Linear regression model created successfully!")
print("Random number used:", {random_num})
''')

print(f"\\nRandomly named script saved as: {random_filename}")