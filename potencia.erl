-module(potencia).
-export([potencia/2]).

% Función recursiva para calcular la potencia de un número
% potencia(Base, Exponente) -> Resultado
potencia(_, 0) -> 1;
potencia(Base, 1) -> Base;
potencia(Base, Exp) when Exp > 1 ->
    Base * potencia(Base, Exp - 1);
potencia(Base, Exp) when Exp < 0 ->
    1 / potencia(Base, -Exp).