namespace java com.example.orderservice
namespace py order_service
namespace go order_service

// Define an order item
struct OrderItem {
  1: i32 productId,
  2: string name,
  3: double price,
  4: i32 quantity
}

// Define an order
struct Order {
  1: i64 orderId,
  2: i64 userId,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: string status,
  6: i64 createdAt
}

// Response structure
struct OrderResponse {
  1: bool success,
  2: string message,
  3: optional Order order
}

// Request structure for creating an order
struct CreateOrderRequest {
  1: i64 userId,
  2: list<OrderItem> items
}

// Exception for order processing
exception OrderException {
  1: string message
}

// The main order service
service OrderService {
  // Create a new order
  OrderResponse createOrder(1: CreateOrderRequest request) throws (1: OrderException ex),
  
  // Get order by ID
  OrderResponse getOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Update order status
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderException ex),
  
  // List orders for a user
  list<Order> getUserOrders(1: i64 userId) throws (1: OrderException ex),
  
  // Cancel an order
  bool cancelOrder(1: i64 orderId) throws (1: OrderException ex)
}