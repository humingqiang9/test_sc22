// Example Thrift service with RPC methods
namespace java com.example.thrift
namespace py example.thrift
namespace php ExampleThrift

// Define a simple data structure
struct User {
  1: i32 id,
  2: string name,
  3: string email,
  4: bool active = true
}

// Exception definition
exception UserNotFound {
  1: string message
}

exception InvalidOperation {
  1: string message
}

// Service definition with RPC methods
service UserService {
  // Create a new user
  User createUser(1: User user) throws (1: InvalidOperation ouch),
  
  // Get user by ID
  User getUser(1: i32 id) throws (1: UserNotFound notFound),
  
  // Update existing user
  bool updateUser(1: User user) throws (1: UserNotFound notFound),
  
  // Delete user by ID
  bool deleteUser(1: i32 id) throws (1: UserNotFound notFound),
  
  // Get all users
  list<User> getAllUsers(),
  
  // Check if service is alive
  bool ping(),
  
  // Get server timestamp
  i64 getServerTime()
}