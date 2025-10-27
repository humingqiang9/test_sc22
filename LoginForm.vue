<template>
  <div class="login-form">
    <h2>Вход в систему</h2>
    <form @submit.prevent="handleSubmit">
      <div class="form-group">
        <label for="email">Email:</label>
        <input
          type="email"
          id="email"
          v-model="email"
          required
          placeholder="Введите ваш email"
        />
      </div>
      
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input
          type="password"
          id="password"
          v-model="password"
          required
          placeholder="Введите ваш пароль"
        />
      </div>
      
      <div class="form-group">
        <button type="submit" :disabled="!isValid">Войти</button>
      </div>
      
      <div class="form-group">
        <a href="#" @click.prevent="$emit('switch-to-register')">Нет аккаунта? Зарегистрироваться</a>
      </div>
    </form>
    
    <div v-if="error" class="error">{{ error }}</div>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      email: '',
      password: '',
      error: null
    }
  },
  computed: {
    isValid() {
      // Проверяем, что email и пароль заполнены
      return this.email && this.password
    }
  },
  methods: {
    async handleSubmit() {
      // Очищаем предыдущую ошибку
      this.error = null
      
      try {
        // Здесь будет логика для отправки данных на сервер
        const response = await this.login(this.email, this.password)
        
        if (response.success) {
          // Успешный вход - эмитим событие
          this.$emit('login-success', response.user)
        } else {
          this.error = response.message || 'Ошибка входа'
        }
      } catch (err) {
        this.error = 'Произошла ошибка при входе'
      }
    },
    // Заглушка для функции входа
    login(email, password) {
      // В реальном приложении здесь будет запрос к API
      return new Promise((resolve) => {
        setTimeout(() => {
          // Простая проверка для демонстрации
          if (email === 'user@example.com' && password === 'password') {
            resolve({ success: true, user: { email, name: 'Пользователь' } })
          } else {
            resolve({ success: false, message: 'Неверный email или пароль' })
          }
        }, 500)
      })
    }
  }
}
</script>

<style scoped>
.login-form {
  max-width: 400px;
  margin: 0 auto;
  padding: 20px;
  border: 1px solid #ddd;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.form-group {
  margin-bottom: 15px;
}

label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

input {
  width: 100%;
  padding: 10px;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

input:focus {
  outline: none;
  border-color: #007bff;
}

button {
  width: 100%;
  padding: 10px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 16px;
}

button:hover:not(:disabled) {
  background-color: #0056b3;
}

button:disabled {
  background-color: #ccc;
  cursor: not-allowed;
}

.error {
  color: red;
  text-align: center;
  margin-top: 10px;
}

a {
  color: #007bff;
  text-decoration: none;
}

a:hover {
  text-decoration: underline;
}
</style>