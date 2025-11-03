<template>
  <div>
    <h1>Exemplo de Propriedade Computada com Filtro</h1>
    
    <input v-model="searchTerm" placeholder="Filtrar itens..." />
    
    <ul>
      <li v-for="item in filteredItems" :key="item.id">
        {{ item.name }} - {{ item.category }}
      </li>
    </ul>
    
    <button @click="saveToFile">Salvar Filtrados em Arquivo</button>
  </div>
</template>

<script>
import { ref, computed } from 'vue'

export default {
  name: 'ComputedFilterExample',
  setup() {
    // Dados de exemplo
    const items = ref([
      { id: 1, name: 'Produto A', category: 'Eletrônicos' },
      { id: 2, name: 'Produto B', category: 'Roupas' },
      { id: 3, name: 'Produto C', category: 'Eletrônicos' },
      { id: 4, name: 'Produto D', category: 'Livros' },
      { id: 5, name: 'Produto E', category: 'Roupas' }
    ])
    
    // Termo de busca para o filtro
    const searchTerm = ref('')
    
    // Propriedade computada para filtrar a lista
    const filteredItems = computed(() => {
      if (!searchTerm.value) {
        return items.value
      }
      
      return items.value.filter(item => 
        item.name.toLowerCase().includes(searchTerm.value.toLowerCase()) ||
        item.category.toLowerCase().includes(searchTerm.value.toLowerCase())
      )
    })
    
    // Função para salvar os itens filtrados em um arquivo com nome aleatório
    const saveToFile = () => {
      // Gerar nome de arquivo aleatório
      const randomFileName = `filtered-items-${Math.random().toString(36).substring(2, 10)}.json`
      
      // Converter os itens filtrados para JSON
      const dataStr = JSON.stringify(filteredItems.value, null, 2)
      const dataUri = 'data:application/json;charset=utf-8,'+ encodeURIComponent(dataStr)
      
      // Criar elemento de link e simular clique para download
      const exportFileDefaultName = randomFileName
      const linkElement = document.createElement('a')
      linkElement.setAttribute('href', dataUri)
      linkElement.setAttribute('download', exportFileDefaultName)
      linkElement.click()
    }
    
    return {
      items,
      searchTerm,
      filteredItems,
      saveToFile
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}

input {
  margin-bottom: 20px;
  padding: 8px;
  width: 300px;
}

ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 8px;
  margin: 4px 0;
  background-color: #f0f0f0;
  border-radius: 4px;
}

button {
  margin-top: 20px;
  padding: 10px 15px;
  background-color: #4CAF50;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

button:hover {
  background-color: #45a049;
}
</style>