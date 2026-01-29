import random, strutils

proc printMultiplicationTable(): void =
    echo "Таблица умножения:"
    echo "------------------"
    for i in 1..9:
        for j in 1..9:
            stdout.write i * j
            if j < 9:
                stdout.write "\t"
        echo ""

# Вызов процедуры
printMultiplicationTable()
