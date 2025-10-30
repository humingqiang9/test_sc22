// Definição de um serviço Thrift de exemplo
namespace java com.example.thrift
namespace py example.thrift

// Definição de tipos
struct User {
  1: i32 id,
  2: string name,
  3: string email
}

struct Request {
  1: string operation,
  2: map<string, string> params
}

struct Response {
  1: bool success,
  2: string message,
  3: string data
}

// Exceção personalizada
exception ServiceException {
  1: string message,
  2: i32 code
}

// Definição do serviço
service CalculatorService {
  i32 add(1: i32 num1, 2: i32 num2),
  i32 subtract(1: i32 num1, 2: i32 num2),
  i32 multiply(1: i32 num1, 2: i32 num2),
  i32 divide(1: i32 num1, 2: i32 num2) throws (1: ServiceException ex),
  list<i32> fibonacci(1: i32 n)
}

// Outro serviço de exemplo
service UserService {
  User getUser(1: i32 id) throws (1: ServiceException ex),
  list<User> getAllUsers(),
  bool createUser(1: User user) throws (1: ServiceException ex),
  bool updateUser(1: User user) throws (1: ServiceException ex),
  bool deleteUser(1: i32 id) throws (1: ServiceException ex)
}

// Serviço genérico
service GenericService {
  Response processRequest(1: Request request) throws (1: ServiceException ex)
}