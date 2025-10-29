// Rust Ownership Demonstration
// This code shows the core concepts of ownership in Rust

fn main() {
    // 1. Each value in Rust has a variable that's called its owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // 2. There can only be one owner at a time
    // When we transfer ownership, the original variable becomes invalid
    let s2 = s1; // Ownership of the string data moves from s1 to s2
    // println!("s1: {}", s1); // This would cause a compile-time error!
    println!("s2: {}", s2);

    // 3. When the owner goes out of scope, the value will be dropped
    {
        let s3 = String::from("world");
        println!("s3: {}", s3);
        // s3 goes out of scope here and is dropped
    } // s3 is no longer accessible here

    // 4. Demonstrating function ownership transfer
    let s4 = String::from("ownership");
    println!("Before function call: {}", s4);
    take_ownership(s4); // s4's value is moved to the function
    // println!("After function call: {}", s4); // This would cause a compile-time error!

    // 5. Demonstrating borrowing (reference)
    let s5 = String::from("borrowing");
    let len = calculate_length(&s5); // Pass a reference, not the value itself
    println!("The length of '{}' is {}.", s5, len); // s5 is still valid here

    // 6. Mutable borrowing
    let mut s6 = String::from("hello");
    println!("Before mutation: {}", s6);
    change_string(&mut s6); // Pass a mutable reference
    println!("After mutation: {}", s6);

    // 7. Demonstrating scope with references
    let s7 = String::from("scope");
    let r1 = &s7; // r1 is a reference to s7
    println!("r1: {}", r1);
    // s7 remains valid as long as r1 is in scope
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("The string value is: {}", some_string);
    // some_string goes out of scope here, and the memory is freed
}

// Function that calculates length using a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    // s is a reference to a String, not the String itself
    // No ownership is transferred
    s.len() // length is returned, but s is not freed
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that modifies a string through a mutable reference
fn change_string(some_string: &mut String) {
    some_string.push_str(", world!"); // Append to the string
    // The original string is modified through the mutable reference
}