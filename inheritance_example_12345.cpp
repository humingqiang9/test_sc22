#include <iostream>
#include <string>

// Base class
class Animal {
protected:
    std::string name;
    int age;

public:
    // Constructor
    Animal(const std::string& n, int a) : name(n), age(a) {
        std::cout << "Animal constructor called for " << name << std::endl;
    }

    // Virtual destructor
    virtual ~Animal() {
        std::cout << "Animal destructor called for " << name << std::endl;
    }

    // Virtual function that can be overridden
    virtual void makeSound() const {
        std::cout << name << " makes a sound" << std::endl;
    }

    // Regular member function
    void eat() const {
        std::cout << name << " is eating" << std::endl;
    }

    // Getter functions
    std::string getName() const { return name; }
    int getAge() const { return age; }
};

// Derived class
class Dog : public Animal {
private:
    std::string breed;

public:
    // Constructor - calls base class constructor
    Dog(const std::string& n, int a, const std::string& b) 
        : Animal(n, a), breed(b) {
        std::cout << "Dog constructor called for " << name << std::endl;
    }

    // Destructor
    ~Dog() {
        std::cout << "Dog destructor called for " << name << std::endl;
    }

    // Override the virtual function from base class
    void makeSound() const override {
        std::cout << name << " barks: Woof! Woof!" << std::endl;
    }

    // Additional method specific to Dog
    void wagTail() const {
        std::cout << name << " wags tail happily" << std::endl;
    }

    // Getter for breed
    std::string getBreed() const { return breed; }
};

// Another derived class to show multiple derived classes
class Cat : public Animal {
private:
    bool isIndoor;

public:
    // Constructor
    Cat(const std::string& n, int a, bool indoor) 
        : Animal(n, a), isIndoor(indoor) {
        std::cout << "Cat constructor called for " << name << std::endl;
    }

    // Destructor
    ~Cat() {
        std::cout << "Cat destructor called for " << name << std::endl;
    }

    // Override the virtual function from base class
    void makeSound() const override {
        std::cout << name << " meows: Meow! Meow!" << std::endl;
    }

    // Additional method specific to Cat
    void purr() const {
        std::cout << name << " purrs contentedly" << std::endl;
    }

    // Getter for isIndoor
    bool getIsIndoor() const { return isIndoor; }
};

// Example usage
int main() {
    std::cout << "=== Creating base class object ===" << std::endl;
    Animal genericAnimal("Generic Animal", 5);
    genericAnimal.makeSound();
    genericAnimal.eat();

    std::cout << "\n=== Creating derived class objects ===" << std::endl;
    Dog dog("Buddy", 3, "Golden Retriever");
    dog.makeSound();  // Calls overridden method
    dog.eat();        // Calls base class method
    dog.wagTail();    // Calls derived class method

    std::cout << "\n";
    Cat cat("Whiskers", 2, true);
    cat.makeSound();  // Calls overridden method
    cat.eat();        // Calls base class method
    cat.purr();       // Calls derived class method

    std::cout << "\n=== Using polymorphism ===" << std::endl;
    Animal* animalPtr;

    animalPtr = &dog;
    animalPtr->makeSound();  // Calls Dog's makeSound due to virtual function

    animalPtr = &cat;
    animalPtr->makeSound();  // Calls Cat's makeSound due to virtual function

    std::cout << "\n=== Demonstrating inheritance hierarchy ===" << std::endl;
    std::cout << "Dog " << dog.getName() << " is " << dog.getAge() << " years old and is a " << dog.getBreed() << std::endl;
    std::cout << "Cat " << cat.getName() << " is " << cat.getAge() << " years old and is indoor: " << (cat.getIsIndoor() ? "yes" : "no") << std::endl;

    return 0;
}