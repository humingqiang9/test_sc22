<template>
  <div>
    <h2>Vue自定义聚焦指令示例</h2>
    <input 
      type="text" 
      v-focus 
      placeholder="这个输入框会在页面加载时自动聚焦"
    />
    <br><br>
    <input 
      type="text" 
      v-model="inputValue"
      placeholder="另一个输入框"
    />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  data() {
    return {
      inputValue: ''
    }
  },
  directives: {
    // 定义自定义聚焦指令
    focus: {
      // 当被绑定的元素挂载到 DOM 中时...
      mounted(el) {
        // 聚焦元素
        el.focus()
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 10px;
  margin: 10px 0;
  border: 2px solid #ccc;
  border-radius: 4px;
  font-size: 16px;
}

input:focus {
  border-color: #409eff;
  outline: none;
}
</style>