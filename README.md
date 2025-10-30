# humingqiang9-test_sc22

# Rust Ownership Demonstration

This project contains a Rust program that demonstrates the key concepts of ownership in Rust programming language.

## File: `ownership_demo.rs`

The `ownership_demo.rs` file contains comprehensive examples of:

1. **Basic ownership**: How variables are valid from creation to going out of scope
2. **Move semantics**: How assigning a value transfers ownership
3. **Cloning**: Creating deep copies to avoid moving ownership
4. **Function ownership**: How passing values to functions can transfer ownership
5. **Returning values**: How ownership is transferred when returning values from functions
6. **References and borrowing**: Using references to avoid transferring ownership
7. **Mutable references**: How to modify data through mutable references
8. **Borrowing rules**: Multiple immutable references OR one mutable reference (but not both)

## Key Concepts Explained

### Ownership Rules
- Each value in Rust has a variable that's called its owner
- There can only be one owner at a time
- When the owner goes out of scope, the value will be dropped

### Borrowing
- References allow you to refer to some value without taking ownership of it
- At any given time, you can have either one mutable reference or any number of immutable references
- References must always be valid

## Running the Code

To run this code, you need to have Rust installed. If you have Rust installed, you can run:

```bash
rustc ownership_demo.rs
./ownership_demo  # On Unix-like systems
# or
./ownership_demo.exe  # On Windows
```

Alternatively, you can use Cargo:
```bash
cargo run
```

## Note

This code demonstrates Rust's memory safety features without requiring garbage collection by using the ownership system, which is checked at compile time.