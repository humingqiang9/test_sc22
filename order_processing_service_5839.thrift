// Thrift IDL для сервиса обработки заказов

namespace java com.example.orderservice
namespace cpp order_service
namespace py order_service

// Структура заказа
struct Order {
  1: i64 id,
  2: string customerName,
  3: string customerEmail,
  4: list<OrderItem> items,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt,
  8: i64 updatedAt
}

// Структура элемента заказа
struct OrderItem {
  1: i64 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Исключение для ошибок сервиса
exception OrderException {
  1: string message,
  2: i32 errorCode
}

// Основной сервис для обработки заказов
service OrderService {
  // Создать новый заказ
  Order createOrder(1: Order order) throws (1: OrderException ex),
  
  // Получить заказ по ID
  Order getOrderById(1: i64 orderId) throws (1: OrderException ex),
  
  // Обновить статус заказа
  bool updateOrderStatus(1: i64 orderId, 2: string newStatus) throws (1: OrderException ex),
  
  // Получить все заказы клиента
  list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderException ex),
  
  // Отменить заказ
  bool cancelOrder(1: i64 orderId) throws (1: OrderException ex)
}