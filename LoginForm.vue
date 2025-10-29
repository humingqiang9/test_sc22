<template>
  <div class="login-form-container">
    <form @submit.prevent="handleSubmit" class="login-form">
      <h2>Вход в систему</h2>
      
      <div class="form-group">
        <label for="email">Email или имя пользователя</label>
        <input
          id="email"
          v-model="email"
          type="text"
          class="form-control"
          :class="{ 'is-invalid': errors.email }"
          placeholder="Введите ваш email или имя пользователя"
          required
        />
        <div v-if="errors.email" class="invalid-feedback">
          {{ errors.email }}
        </div>
      </div>
      
      <div class="form-group">
        <label for="password">Пароль</label>
        <input
          id="password"
          v-model="password"
          type="password"
          class="form-control"
          :class="{ 'is-invalid': errors.password }"
          placeholder="Введите ваш пароль"
          required
        />
        <div v-if="errors.password" class="invalid-feedback">
          {{ errors.password }}
        </div>
      </div>
      
      <div class="form-group">
        <button type="submit" :disabled="loading" class="btn btn-primary">
          <span v-if="loading">Загрузка...</span>
          <span v-else>Войти</span>
        </button>
      </div>
      
      <div v-if="errorMessage" class="alert alert-danger mt-3">
        {{ errorMessage }}
      </div>
    </form>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      email: '',
      password: '',
      errors: {},
      loading: false,
      errorMessage: ''
    }
  },
  methods: {
    validateForm() {
      let isValid = true;
      this.errors = {};
      
      if (!this.email) {
        this.errors.email = 'Email или имя пользователя обязательно';
        isValid = false;
      } else if (!this.isValidEmail(this.email) && this.email.length < 3) {
        this.errors.email = 'Введите корректный email или имя пользователя (минимум 3 символа)';
        isValid = false;
      }
      
      if (!this.password) {
        this.errors.password = 'Пароль обязателен';
        isValid = false;
      } else if (this.password.length < 6) {
        this.errors.password = 'Пароль должен содержать минимум 6 символов';
        isValid = false;
      }
      
      return isValid;
    },
    
    isValidEmail(email) {
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      return emailRegex.test(email);
    },
    
    async handleSubmit() {
      if (!this.validateForm()) {
        return;
      }
      
      this.loading = true;
      this.errorMessage = '';
      
      try {
        // Simulate API call
        await new Promise(resolve => setTimeout(resolve, 1500));
        
        // Here you would typically make an API call to authenticate the user
        console.log('Login attempt with:', { email: this.email, password: this.password });
        
        // For demonstration purposes, we'll just emit a success event
        this.$emit('login', { email: this.email, password: this.password });
        
        // Reset form
        this.email = '';
        this.password = '';
        this.errors = {};
      } catch (error) {
        this.errorMessage = 'Ошибка входа. Пожалуйста, проверьте свои данные и попробуйте снова.';
        console.error('Login error:', error);
      } finally {
        this.loading = false;
      }
    }
  }
}
</script>

<style scoped>
.login-form-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 300px;
  padding: 20px;
}

.login-form {
  width: 100%;
  max-width: 400px;
  padding: 2rem;
  border: 1px solid #ddd;
  border-radius: 8px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  background-color: #fff;
}

.form-group {
  margin-bottom: 1rem;
}

label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: bold;
}

.form-control {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ccc;
  border-radius: 4px;
  font-size: 1rem;
  box-sizing: border-box;
}

.form-control:focus {
  outline: none;
  border-color: #007bff;
  box-shadow: 0 0 0 2px rgba(0, 123, 255, 0.25);
}

.form-control.is-invalid {
  border-color: #dc3545;
}

.invalid-feedback {
  color: #dc3545;
  font-size: 0.875rem;
  margin-top: 0.25rem;
}

.btn {
  padding: 0.75rem 1.5rem;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  cursor: pointer;
  width: 100%;
}

.btn-primary {
  background-color: #007bff;
  color: white;
}

.btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.alert {
  padding: 0.75rem;
  border-radius: 4px;
  font-size: 0.875rem;
}

.alert-danger {
  background-color: #f8d7da;
  color: #721c24;
  border: 1px solid #f5c6cb;
}
</style>