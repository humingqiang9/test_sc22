// Rust Ownership Demonstration
// This program shows the key concepts of ownership in Rust

fn main() {
    // 1. Basic ownership: when a variable goes out of scope, its value is dropped
    {
        let s = String::from("hello"); // s is valid from this point forward
        println!("Value of s: {}", s);
        // s goes out of scope here and Rust calls drop() to free the memory
    } // s is no longer valid here

    // 2. Move semantics: assigning a value to another variable transfers ownership
    let s1 = String::from("hello");
    let s2 = s1; // s1's ownership is moved to s2
    // println!("{}", s1); // This would cause a compile error! s1 is no longer valid
    
    println!("Value of s2: {}", s2);

    // 3. Cloning: creating a deep copy to avoid moving ownership
    let s3 = String::from("world");
    let s4 = s3.clone(); // Creates a deep copy, both s3 and s4 are valid
    
    println!("s3: {}, s4: {}", s3, s4);

    // 4. Function ownership: passing values to functions can transfer ownership
    let s5 = String::from("hello");
    takes_ownership(s5); // s5's ownership is moved to the function
    // println!("{}", s5); // This would cause a compile error!
    
    let x = 5; // Integer types implement Copy trait, so no ownership transfer occurs
    makes_copy(x); // x is copied, not moved
    println!("x is still valid after function call: {}", x); // This works fine

    // 5. Returning values and scope
    let s6 = gives_ownership(); // Function gives ownership of returned value
    let s7 = String::from("hello");
    let s8 = takes_and_gives_back(s7); // Transfers ownership to function and back
    
    println!("s6: {}, s8: {}", s6, s8);

    // 6. References and borrowing
    let s9 = String::from("hello");
    let len = calculate_length(&s9); // Pass reference, no ownership transfer
    println!("The length of '{}' is {}.", s9, len); // s9 is still valid

    // 7. Mutable references
    let mut s10 = String::from("hello");
    change(&mut s10); // Pass mutable reference
    println!("After mutation: {}", s10);

    // 8. Multiple immutable references OR one mutable reference (but not both)
    let r1 = &s10; // no problem
    let r2 = &s10; // no problem
    println!("{} and {}", r1, r2);
    // r1 and r2 are no longer used after this point

    let r3 = &mut s10; // no problem: r1 and r2 are out of scope
    println!("{}", r3);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("The string value is: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for types that implement Copy trait)
fn makes_copy(some_integer: i32) {
    println!("The integer value is: {}", some_integer);
    // some_integer goes out of scope here, but since i32 implements Copy, nothing special happens
}

// Function that gives ownership of a new String
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // Return ownership of the string
}

// Function that takes ownership and returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership of the received string
}

// Function that calculates length using a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference to a String, so no ownership is transferred
}

// Function that modifies a string through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world"); // Append to the string
}