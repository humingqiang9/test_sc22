namespace java com.example.order
namespace cpp order
namespace py order_service

// Define an Order structure
struct Order {
  1: i32 id,
  2: string customer_name,
  3: string customer_email,
  4: list<OrderItem> items,
  5: double total_amount,
  6: string status,
  7: i64 created_at
}

// Define an OrderItem structure
struct OrderItem {
  1: i32 product_id,
  2: string product_name,
  3: i32 quantity,
  4: double unit_price
}

// Define a request for creating an order
struct CreateOrderRequest {
  1: string customer_name,
  2: string customer_email,
  3: list<OrderItem> items
}

// Define a response for order creation
struct CreateOrderResponse {
  1: bool success,
  2: i32 order_id,
  3: string message
}

// Define exceptions
exception OrderException {
  1: string message
}

// Define the OrderService interface
service OrderService {
  // Create a new order
  CreateOrderResponse createOrder(1: CreateOrderRequest request) throws (1: OrderException ex),
  
  // Get order by ID
  Order getOrder(1: i32 order_id) throws (1: OrderException ex),
  
  // Update order status
  bool updateOrderStatus(1: i32 order_id, 2: string status) throws (1: OrderException ex),
  
  // Cancel an order
  bool cancelOrder(1: i32 order_id) throws (1: OrderException ex),
  
  // List all orders for a customer
  list<Order> getOrdersByCustomer(1: string customer_email) throws (1: OrderException ex)
}