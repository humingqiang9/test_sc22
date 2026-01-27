-- Функция для вычисления площади круга
function circle_area(radius)
    local pi = 3.141592653589793
    return pi * radius * radius
end

-- Пример использования
local r = 5
print("Площадь круга с радиусом " .. r .. " равна " .. circle_area(r))