defmodule Greeting do
  @doc """
  Prints a greeting message
  """
  def hello(name) do
    IO.puts("Hello, #{name}!")
  end

  @doc """
  Returns a greeting message as a string
  """
  def greet(name) do
    "Hello, #{name}!"
  end
end