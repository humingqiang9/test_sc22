// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    z: f32 = 0.0, // по умолчанию z равен 0.0
    
    // Метод для вычисления расстояния от начала координат
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y + self.z * self.z);
    }
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point({d}, {d}, {d})\n", .{ self.x, self.y, self.z });
    }
};

const std = @import("std");

pub fn main() void {
    // Создание экземпляра структуры точки
    var point = Point{ .x = 3.0, .y = 4.0, .z = 5.0 };
    
    // Вывод информации о точке
    point.print();
    
    // Вывод расстояния от начала координат
    std.debug.print("Distance from origin: {d}\n", .{point.distanceFromOrigin()});
}