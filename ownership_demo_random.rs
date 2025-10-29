// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已经被转移
    println!("s2: {}", s2);

    // 2. 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已经被转移

    // 3. 返回值的所有权转移
    println!("\n=== 返回值的所有权转移 ===");
    let s4 = gives_ownership();  // gives_ownership将所有权转移给s4
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，函数返回后转移给s6
    // println!("{}", s5);  // 这行会报错，因为s5的所有权已经被转移
    println!("s4: {}", s4);
    println!("s6: {}", s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递s7的引用，不转移所有权
    println!("字符串 '{}' 的长度是 {}.", s7, len);  // s7仍然有效

    // 可变引用
    let mut s8 = String::from("hello");
    println!("修改前: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("修改后: {}", s8);

    // 5. 垃圾回收演示
    println!("\n=== 所有权和内存管理 ===");
    {
        let s9 = String::from("hello");
        println!("内部作用域: {}", s9);
        // s9在这里离开作用域，其内存被自动释放
    } // 作用域结束，s9不再有效

    // 创建大字符串以演示内存分配
    let big_string = String::from("这是一个很长的字符串，用于演示Rust的所有权和内存管理机制");
    println!("大字符串长度: {}", big_string.len());
    // big_string在这里离开作用域，内存被自动释放
}

fn take_ownership(some_string: String) {
    println!("接收的字符串: {}", some_string);
    // some_string在这里离开作用域，其内存被释放
}

fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string  // 返回值的所有权转移给调用者
}

fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 接收所有权并返回给调用者
}

fn calculate_length(s: &String) -> usize {
    s.len()  // s是引用，不拥有所有权，所以不会在函数结束时被释放
}

fn change(some_string: &mut String) {
    some_string.push_str(", world");  // 通过可变引用修改原始值
}