# Exemplo de concorrência com processos em Elixir
# Salvando em arquivo com nome aleatório como solicitado

defmodule ConcorrenciaExemplo do
  # Função para demonstrar criação de processos com spawn
  def exemplo_spawn do
    # Processo 1
    pid1 = spawn(fn -> loop_recebimento("Processo 1") end)
    
    # Processo 2
    pid2 = spawn(fn -> loop_recebimento("Processo 2") end)
    
    # Enviando mensagens para os processos
    send(pid1, {:mensagem, "Olá do processo principal!"})
    send(pid2, {:mensagem, "Elixir é concorrente!"})
    
    # Processo filho que envia mensagem de volta
    pai = self()
    spawn(fn -> 
      send(pai, {:resposta, "Resposta do processo filho"})
    end)
    
    # Recebendo respostas
    receive do
      {:resposta, msg} -> IO.puts("Recebido: #{msg}")
    after
      1000 -> IO.puts("Nenhuma resposta recebida")
    end
    
    # Aguardar um pouco para ver as saídas dos processos
    Process.sleep(100)
  end
  
  # Função que implementa um loop de recebimento de mensagens
  defp loop_recebimento(nome_processo) do
    receive do
      {:mensagem, conteudo} -> 
        IO.puts("#{nome_processo}: Recebi - #{conteudo}")
        loop_recebimento(nome_processo)
      _ -> 
        IO.puts("#{nome_processo}: Mensagem desconhecida")
        loop_recebimento(nome_processo)
    after
      500 -> 
        IO.puts("#{nome_processo}: Tempo esgotado, encerrando...")
    end
  end
  
  # Exemplo usando Task para criar tarefas concorrentes
  def exemplo_task do
    # Criando tarefas concorrentes
    task1 = Task.async(fn -> 
      Process.sleep(1000)
      "Resultado da tarefa 1"
    end)
    
    task2 = Task.async(fn -> 
      Process.sleep(500)
      "Resultado da tarefa 2"
    end)
    
    # Obtendo resultados das tarefas
    resultado1 = Task.await(task1)
    resultado2 = Task.await(task2)
    
    IO.puts("Tarefa 1: #{resultado1}")
    IO.puts("Tarefa 2: #{resultado2}")
  end
  
  # Exemplo usando Agent para estado compartilhado
  def exemplo_agent do
    # Criando um agente com estado inicial
    {:ok, pid} = Agent.start_link(fn -> 0 end, name: :contador)
    
    # Atualizando o estado concorrentemente
    spawn(fn -> Agent.update(:contador, &(&1 + 1)) end)
    spawn(fn -> Agent.update(:contador, &(&1 + 2)) end)
    spawn(fn -> Agent.update(:contador, &(&1 + 3)) end)
    
    # Aguardando um pouco para as atualizações serem processadas
    Process.sleep(100)
    
    # Lendo o estado final
    valor = Agent.get(:contador, &(&1))
    IO.puts("Valor final do contador: #{valor}")
    
    # Parando o agente
    Agent.stop(:contador)
  end
  
  # Função principal para rodar todos os exemplos
  def executar_todos_exemplos do
    IO.puts("=== Exemplo de Spawn ===")
    exemplo_spawn()
    
    IO.puts("\n=== Exemplo de Task ===")
    exemplo_task()
    
    IO.puts("\n=== Exemplo de Agent ===")
    exemplo_agent()
  end
end

# Executando os exemplos
ConcorrenciaExemplo.executar_todos_exemplos()