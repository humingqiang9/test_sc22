# Exemplo de processos concorrentes em Elixir
defmodule ProcessosConcorrentes do
  # Função que será executada em um processo separado
  def worker(nome, mensagem) do
    receive do
      {:start, pid} ->
        send pid, {:response, "Processo #{nome} recebeu: #{mensagem}"}
    end
  end

  # Função para demonstrar spawn de processos
  def exemplo_spawn do
    # Criando processos concorrentes
    pid1 = spawn(__MODULE__, :worker, ["A", "Olá"])
    pid2 = spawn(__MODULE__, :worker, ["B", "Mundo"])
    pid3 = spawn(__MODULE__, :worker, ["C", "Elixir"])

    # Enviando mensagens para os processos
    send pid1, {:start, self()}
    send pid2, {:start, self()}
    send pid3, {:start, self()}

    # Recebendo respostas
    resposta1 = receive do
      {:response, msg} -> msg
    after 1000 -> "Timeout"
    end

    resposta2 = receive do
      {:response, msg} -> msg
    after 1000 -> "Timeout"
    end

    resposta3 = receive do
      {:response, msg} -> msg
    after 1000 -> "Timeout"
    end

    [resposta1, resposta2, resposta3]
  end

  # Exemplo usando Task para concorrência
  def exemplo_task do
    task1 = Task.async(fn -> processar_lentamente("Tarefa 1", 1000) end)
    task2 = Task.async(fn -> processar_lentamente("Tarefa 2", 500) end)
    task3 = Task.async(fn -> processar_lentamente("Tarefa 3", 1500) end)

    # Aguardando resultados
    [
      Task.await(task1),
      Task.await(task2),
      Task.await(task3)
    ]
  end

  # Função auxiliar que simula processamento
  defp processar_lentamente(nome, tempo_ms) do
    Process.sleep(tempo_ms)
    "#{nome} concluída após #{tempo_ms}ms"
  end
end

# Demonstração de uso
IO.puts "=== Exemplo de Spawn de Processos ==="
resultados_spawn = ProcessosConcorrentes.exemplo_spawn
Enum.each(resultados_spawn, fn resultado -> IO.puts(resultado) end)

IO.puts "\n=== Exemplo de Tasks Concorrentes ==="
resultados_task = ProcessosConcorrentes.exemplo_task
Enum.each(resultados_task, fn resultado -> IO.puts(resultado) end)

# Exemplo de monitoramento de processos
IO.puts "\n=== Exemplo de Monitoramento de Processos ==="
parent = self()
child = spawn(fn ->
  Process.sleep(1000)
  send parent, {:child_done, "Processo filho terminou"}
end)

ref = Process.monitor(child)
send child, :go

receive do
  {:child_done, msg} ->
    IO.puts(msg)
    Process.demonitor(ref, [:flush])
after
  2000 ->
    IO.puts("Timeout esperando pelo processo filho")
end