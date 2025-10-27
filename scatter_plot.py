import matplotlib.pyplot as plt
import numpy as np
import random
import string
import os

# Генерация случайных данных для диаграммы рассеяния
n_points = 100
x = np.random.randn(n_points)
y = np.random.randn(n_points)

# Создание диаграммы рассеяния
plt.figure(figsize=(8, 6))
plt.scatter(x, y, alpha=0.7)
plt.title('Scatter Plot')
plt.xlabel('X values')
plt.ylabel('Y values')
plt.grid(True)

# Генерация случайного имени файла
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"{random_name}.png"

# Сохранение диаграммы в файл
plt.savefig(filename)
print(f"Scatter plot saved as {filename}")
plt.show()