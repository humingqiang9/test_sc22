// Определение Thrift-сервиса для обработки заказов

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
  4: double unitPrice
}

// Структура ответа
struct OrderResponse {
  1: bool success,
  2: string message,
  3: optional Order order
}

// Исключение для ошибок
exception OrderException {
  1: string message
}

// Сервис для обработки заказов
service OrderService {
  // Создать новый заказ
  OrderResponse createOrder(1: Order order) throws (1: OrderException ex),
  
  // Получить заказ по ID
  OrderResponse getOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Обновить статус заказа
  OrderResponse updateOrderStatus(1: i64 orderId, 2: string newStatus) throws (1: OrderException ex),
  
  // Получить все заказы клиента
  list<Order> getCustomerOrders(1: string customerEmail) throws (1: OrderException ex),
  
  // Удалить заказ
  bool deleteOrder(1: i64 orderId) throws (1: OrderException ex)
}