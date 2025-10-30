// Rust Ownership Demonstration
// This code shows the core concepts of ownership in Rust

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1);  // This would cause a compile error!
    println!("s2: {}", s2);

    // Example 2: Function ownership transfer
    println!("\n=== Example 2: Function Ownership Transfer ===");
    let s3 = String::from("world");
    takes_ownership(s3);  // s3 is moved into the function
    // println!("{}", s3);  // This would cause a compile error!

    let x = 5;
    makes_copy(x);  // x is copied (not moved) since it's an integer
    println!("x is still valid after function call: {}", x);  // This works fine

    // Example 3: Functions that return values and transfer ownership
    println!("\n=== Example 3: Functions Returning Ownership ===");
    let s4 = String::from("hello");
    let s5 = takes_and_gives_back(s4);  // s4 is moved to the function, and returned value is assigned to s5
    println!("s5: {}", s5);
    
    // Example 4: Borrowing to avoid taking ownership
    println!("\n=== Example 4: Borrowing (References) ===");
    let s6 = String::from("hello");
    let len = calculate_length(&s6);  // Pass a reference instead of taking ownership
    println!("The length of '{}' is {}.", s6, len);  // s6 is still valid here

    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    let mut s7 = String::from("hello");
    println!("Before change: {}", s7);
    change(&mut s7);  // Pass a mutable reference
    println!("After change: {}", s7);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (not ownership transfer) - integers are Copy types
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope here, but since i32 is Copy, nothing special happens
}

// Function that takes ownership and returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // Return ownership to the calling function
}

// Function that borrows (references) a string without taking ownership
fn calculate_length(s: &String) -> usize {
    s.len()  // s is a reference to a String, so it doesn't take ownership
}  // s goes out of scope here, but since it doesn't own the value, nothing happens

// Function that mutably borrows a string to modify it
fn change(some_string: &mut String) {
    some_string.push_str(", world");  // Append to the string
}