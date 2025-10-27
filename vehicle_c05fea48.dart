class Car {
  String brand;
  int year;

  Car({required this.brand, required this.year});

  @override
  String toString() {
    return 'Car(brand: $brand, year: $year)';
  }
}

void main() {
  // Example usage
  var myCar = Car(brand: 'Honda', year: 2023);
  print(myCar);
}