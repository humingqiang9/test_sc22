<template>
  <div>
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
    <br><br>
    <input v-focus-on-demand type="text" placeholder="点击按钮后这个输入框会获得焦点" />
    <button @click="focusInput">聚焦输入框</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  data() {
    return {
      focusInputDemand: false
    }
  },
  directives: {
    // 自定义聚焦指令 - 页面加载时自动聚焦
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 条件聚焦指令 - 根据数据变化聚焦
    'focus-on-demand': {
      mounted(el, binding) {
        if (binding.value) {
          el.focus();
        }
      },
      updated(el, binding) {
        if (binding.value) {
          el.focus();
        }
      }
    }
  },
  methods: {
    focusInput() {
      this.focusInputDemand = true;
    }
  }
}
</script>

<style>
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
button {
  padding: 8px 12px;
  margin: 5px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
</style>