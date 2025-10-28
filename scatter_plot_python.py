# Python script to create a scatter plot and save with a random filename

import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate sample data
np.random.seed(123)  # for reproducible results
x = np.random.normal(size=100)
y = 2 * x + np.random.normal(size=100, scale=0.5)

# Generate a random filename
random_name = "scatter_plot_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".png"

# Create the scatter plot
plt.figure(figsize=(10, 8))
plt.scatter(x, y, alpha=0.6, color='blue')
plt.plot(np.unique(x), np.poly1d(np.polyfit(x, y, 1))(np.unique(x)), color='red')  # regression line
plt.title('Scatter Plot')
plt.xlabel('X Values')
plt.ylabel('Y Values')
plt.grid(True, alpha=0.3)

# Save the plot with the random filename
plt.savefig(random_name)
plt.close()

print(f"Scatter plot saved as: {random_name}")