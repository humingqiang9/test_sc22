import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_sample_data():
    # Create random input data
    X = np.random.randn(100, 1).astype(np.float32)
    # Create output data with a known relationship (y = 2x + 1) plus noise
    y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)
    return X, y

# Build the linear regression model
def build_linear_model():
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,), activation='linear')
    ])
    
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

# Generate sample data
X_train, y_train = generate_sample_data()

# Build the model
model = build_linear_model()

# Display model architecture
model.summary()

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, epochs=100, verbose=0)

# Evaluate the model
loss, mae = model.evaluate(X_train, y_train, verbose=0)
print(f"Final loss: {loss:.4f}")
print(f"Mean Absolute Error: {mae:.4f}")

# Make a prediction with the trained model
sample_input = np.array([[1.0]], dtype=np.float32)
prediction = model.predict(sample_input, verbose=0)
print(f"Prediction for input {sample_input[0][0]}: {prediction[0][0]:.4f}")

# Save the model
model.save('linear_regression_trained_model.h5')
print("Model saved as 'linear_regression_trained_model.h5'")