<template>
  <div class="counter-container">
    <h2>Click Counter</h2>
    <button @click="incrementCounter" class="counter-button">
      Clicked {{ count }} times
    </button>
    <p v-if="count > 10" class="bonus-text">You've clicked more than 10 times! Great job!</p>
  </div>
</template>

<script>
export default {
  name: 'CounterButton',
  data() {
    return {
      count: 0
    }
  },
  methods: {
    incrementCounter() {
      this.count++
    }
  }
}
</script>

<style scoped>
.counter-container {
  text-align: center;
  padding: 20px;
}

.counter-button {
  background-color: #42b883;
  color: white;
  border: none;
  padding: 15px 30px;
  font-size: 18px;
  border-radius: 5px;
  cursor: pointer;
  margin: 10px;
}

.counter-button:hover {
  background-color: #369870;
}

.bonus-text {
  color: #42b883;
  font-weight: bold;
  margin-top: 15px;
}
</style>