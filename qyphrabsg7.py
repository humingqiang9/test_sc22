import tensorflow as tf
import numpy as np

# Generate sample data
X = np.random.randn(100, 1).astype(np.float32)
y = 2.0 * X + 1.0 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the model...")
model.fit(X, y, epochs=10, verbose=0)

# Print final loss
loss = model.evaluate(X, y, verbose=0)
print(f"Final loss: {loss}")

# Get weights
weights, bias = model.layers[0].get_weights()
print(f"Weight: {weights[0][0]:.3f}, Bias: {bias[0]:.3f}")
