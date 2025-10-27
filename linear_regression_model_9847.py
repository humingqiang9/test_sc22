import tensorflow as tf
import numpy as np
import random

# Randomly generated TensorFlow linear regression model script
# Random number: 9847

# Simple linear regression model
inputs = tf.keras.Input(shape=(1,))
outputs = tf.keras.layers.Dense(1)(inputs)
model = tf.keras.Model(inputs=inputs, outputs=outputs)

print("TensorFlow linear regression model created successfully!")
print("Random number used:", 9847)
