// Serviço Thrift com métodos de RPC - Arquivo gerado com nome aleatório
namespace java com.random.thrift
namespace py random.thrift

// Estrutura de dados para representar um produto
struct Product {
  1: i32 id,
  2: string name,
  3: double price,
  4: string description
}

// Estrutura para representar um pedido
struct Order {
  1: i32 id,
  2: list<Product> items,
  3: string customer_name,
  4: string customer_email,
  5: string status
}

// Exceção personalizada para erros de negócio
exception OrderException {
  1: string message,
  2: i32 error_code
}

// Serviço de gerenciamento de produtos
service ProductService {
  Product getProduct(1: i32 product_id) throws (1: OrderException ex),
  list<Product> getAllProducts(),
  bool addProduct(1: Product product) throws (1: OrderException ex),
  bool updateProduct(1: Product product) throws (1: OrderException ex),
  bool deleteProduct(1: i32 product_id) throws (1: OrderException ex),
  list<Product> searchProducts(1: string query)
}

// Serviço de gerenciamento de pedidos
service OrderService {
  Order createOrder(1: Order order) throws (1: OrderException ex),
  Order getOrder(1: i32 order_id) throws (1: OrderException ex),
  list<Order> getOrdersByCustomer(1: string customer_email),
  bool updateOrderStatus(1: i32 order_id, 2: string new_status) throws (1: OrderException ex),
  bool cancelOrder(1: i32 order_id) throws (1: OrderException ex)
}

// Serviço de autenticação
service AuthService {
  bool authenticate(1: string username, 2: string password),
  bool authorize(1: string token, 2: string resource),
  string generateToken(1: string username) throws (1: OrderException ex)
}