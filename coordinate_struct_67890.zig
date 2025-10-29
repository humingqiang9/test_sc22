// Альтернативная структура для хранения информации о точке
const Coordinate = struct {
    x: f64,
    y: f64,
    
    // Метод для вычисления расстояния между двумя точками
    pub fn distanceTo(self: Coordinate, other: Coordinate) f64 {
        const dx = self.x - other.x;
        const dy = self.y - other.y;
        return @sqrt(dx * dx + dy * dy);
    }
    
    // Метод для проверки, находится ли точка в пределах заданного радиуса от начала координат
    pub fn isInRadius(self: Coordinate, radius: f64) bool {
        return self.x * self.x + self.y * self.y <= radius * radius;
    }
};

const std = @import("std");

pub fn main() void {
    // Создание двух точек
    const point1 = Coordinate{ .x = 1.0, .y = 1.0 };
    const point2 = Coordinate{ .x = 4.0, .y = 5.0 };
    
    // Вывод расстояния между точками
    std.debug.print("Distance between points: {d}\n", .{point1.distanceTo(point2)});
    
    // Проверка, находится ли точка в радиусе 3 от начала координат
    std.debug.print("Is point1 in radius 3: {any}\n", .{point1.isInRadius(3.0)});
}