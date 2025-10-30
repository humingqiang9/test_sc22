namespace java com.example.chat
namespace py chat_message

struct ChatMessage {
  1: required string id,
  2: required string sender,
  3: required string content,
  4: required i64 timestamp,
  5: optional string recipient,
  6: optional bool isRead = false
}

// Example enum for message types
enum MessageType {
  TEXT = 1,
  IMAGE = 2,
  FILE = 3,
  SYSTEM = 4
}