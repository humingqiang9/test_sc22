import tensorflow as tf
import numpy as np
import random
import string

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)
tf.random.set_seed(42)

# Generate some sample data for linear regression
X = np.random.randn(100, 1).astype(np.float32)
y = 2.5 * X + 1.0 + 0.1 * np.random.randn(100, 1).astype(np.float32)  # y = 2.5x + 1 + noise

# Create a simple linear regression model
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

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"Final loss: {loss:.4f}, Final MAE: {mae:.4f}")

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.4f}, Learned bias: {bias[0]:.4f}")
print(f"Expected weight: 2.5000, Expected bias: 1.0000")

print("Model training completed successfully!")