import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate sample data
X = np.random.randn(1000).astype(np.float32)
y = 2 * X + 1 + np.random.randn(1000).astype(np.float32) * 0.1  # y = 2x + 1 + noise

# Create the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=50, verbose=1)

# Print model summary
print("\nModel Summary:")
model.summary()

# Test the model
test_x = np.array([1.0, 2.0, 3.0], dtype=np.float32)
predictions = model.predict(test_x)
print(f"\nTest predictions for {test_x}: {predictions.flatten()}")

# Print the learned parameters (should be close to slope=2 and intercept=1)
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters:")
print(f"Slope (weight): {weights[0][0]:.3f}")
print(f"Intercept (bias): {bias[0]:.3f}")

print("\nLinear regression model created and trained successfully!")