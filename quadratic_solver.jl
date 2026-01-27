# Функция для решения квадратного уравнения ax² + bx + c = 0
function solve_quadratic(a, b, c)
    # Проверка на нулевой коэффициент при x²
    if a == 0
        error("Коэффициент 'a' не может быть равен нулю")
    end
    
    # Вычисление дискриминанта
    D = b^2 - 4*a*c
    
    # Возвращаем корни в зависимости от значения дискриминанта
    if D > 0
        # Два различных действительных корня
        sqrt_D = sqrt(D)
        x1 = (-b + sqrt_D) / (2*a)
        x2 = (-b - sqrt_D) / (2*a)
        return (x1, x2)
    elseif D == 0
        # Один действительный корень (кратности 2)
        x = -b / (2*a)
        return (x,)
    else
        # Два комплексных корня
        real_part = -b / (2*a)
        imaginary_part = sqrt(-D) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        return (x1, x2)
    end
end

# Примеры использования:
# solve_quadratic(1, -3, 2)   # Вернет (2.0, 1.0)
# solve_quadratic(1, 2, 1)    # Вернет (-1.0,)
# solve_quadratic(1, 0, 1)    # Вернет комплексные корни
