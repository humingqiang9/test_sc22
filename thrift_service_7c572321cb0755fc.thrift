// Randomly named Thrift service with RPC methods
namespace java com.random.thrift
namespace py random.thrift
namespace php RandomThrift

// Define a product data structure
struct Product {
  1: i64 id,
  2: string name,
  3: double price,
  4: string description,
  5: i32 quantity
}

// Define an order data structure
struct Order {
  1: i64 id,
  2: i64 userId,
  3: list<Product> products,
  4: string status,
  5: i64 orderDate
}

// Exceptions
exception ProductNotFound {
  1: string message
}

exception OrderError {
  1: string message
}

// Service definition with RPC methods
service ProductService {
  // Add a new product
  Product addProduct(1: Product product) throws (1: OrderError error),
  
  // Get product by ID
  Product getProduct(1: i64 id) throws (1: ProductNotFound notFound),
  
  // Update existing product
  bool updateProduct(1: Product product) throws (1: ProductNotFound notFound),
  
  // Remove product by ID
  bool removeProduct(1: i64 id) throws (1: ProductNotFound notFound),
  
  // Get all products
  list<Product> getAllProducts(),
  
  // Search products by name
  list<Product> searchProducts(1: string query),
  
  // Place a new order
  Order placeOrder(1: Order order) throws (1: OrderError error),
  
  // Get order by ID
  Order getOrder(1: i64 id) throws (1: OrderError error),
  
  // Health check method
  string healthCheck()
}