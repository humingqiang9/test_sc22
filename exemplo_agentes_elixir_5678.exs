# Exemplo de Agentes e GenServers em Elixir para gerenciamento de estado concorrente

# Exemplo de uso de Agent para armazenamento de estado compartilhado
defmodule ExemploAgent do
  def start_link(valor_inicial) do
    Agent.start_link(fn -> valor_inicial end, name: __MODULE__)
  end

  def get do
    Agent.get(__MODULE__, fn state -> state end)
  end

  def put(novo_valor) do
    Agent.update(__MODULE__, fn _state -> novo_valor end)
  end

  def increment do
    Agent.update(__MODULE__, fn state -> state + 1 end)
  end
end

# Exemplo de GenServer para gerenciamento de estado
defmodule Contador do
  use GenServer

  # Cliente
  def start_link(contador \\ 0) do
    GenServer.start_link(__MODULE__, contador, name: __MODULE__)
  end

  def increment do
    GenServer.cast(__MODULE__, :increment)
  end

  def decrement do
    GenServer.cast(__MODULE__, :decrement)
  end

  def get do
    GenServer.call(__MODULE__, :get)
  end

  # Servidor (callbacks)
  def init(contador), do: {:ok, contador}

  def handle_call(:get, _from, contador) do
    {:reply, contador, contador}
  end

  def handle_cast(:increment, contador) do
    {:noreply, contador + 1}
  end

  def handle_cast(:decrement, contador) do
    {:noreply, contador - 1}
  end
end

# Demonstração de concorrência com múltiplos processos
defmodule DemonstracaoConcorrencia do
  def exemplo_processos_multiplos do
    # Criando múltiplos processos que trabalham em paralelo
    1..5
    |> Enum.map(fn i ->
      Task.async(fn ->
        Process.sleep(:rand.uniform(2000))  # Simula trabalho com tempo variável
        "Processo #{i} concluído após #{:rand.uniform(2000)}ms"
      end)
    end)
    |> Enum.map(&Task.await/1)
  end

  def exemplo_comunicacao_mensagens do
    # Criando um processo produtor e consumidores
    parent = self()

    # Processo produtor
    producer = spawn_link(fn ->
      Enum.each(1..5, fn i ->
        send parent, {:data, i}
        Process.sleep(500)
      end)
      send parent, :done
    end)

    # Consumindo mensagens
    consume_messages(parent, [])
  end

  defp consume_messages(parent, acc) do
    receive do
      {:data, value} ->
        IO.puts("Recebido: #{value}")
        consume_messages(parent, [value | acc])
      :done ->
        Enum.reverse(acc)
    after
      5000 -> # Timeout após 5 segundos
        {:error, :timeout}
    end
  end
end

# Demonstração de uso
IO.puts "=== Exemplo de Agent ==="
{:ok, _} = ExemploAgent.start_link(10)
IO.puts("Valor inicial do Agent: #{ExemploAgent.get()}")
ExemploAgent.increment()
IO.puts("Valor após incremento: #{ExemploAgent.get()}")
ExemploAgent.put(42)
IO.puts("Valor após atualização: #{ExemploAgent.get()}")

IO.puts "\n=== Exemplo de GenServer (Contador) ==="
{:ok, _} = Contador.start_link(0)
Contador.increment()
Contador.increment()
Contador.decrement()
IO.puts("Valor do contador: #{Contador.get()}")

IO.puts "\n=== Exemplo de Processos Múltiplos ==="
resultados = DemonstracaoConcorrencia.exemplo_processos_multiplos
Enum.each(resultados, fn resultado -> IO.puts(resultado) end)

IO.puts "\n=== Exemplo de Comunicação de Mensagens ==="
resultados = DemonstracaoConcorrencia.exemplo_comunicacao_mensagens
IO.inspect(resultados, label: "Mensagens recebidas")