// ======================
// Encapsulation Example
// ======================
class BankAccount {
  // Private variable
  double _balance;

  // Constructor
  BankAccount(this._balance);

  // Getter for balance
  double get balance => _balance;

  // Method to deposit money
  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print('Deposited: \$${amount}, New Balance: \$$_balance');
    } else {
      print('Invalid deposit amount');
    }
  }

  // Method to withdraw money
  void withdraw(double amount) {
    if (amount > 0 && amount <= _balance) {
      _balance -= amount;
      print('Withdrawn: \$${amount}, New Balance: \$$_balance');
    } else {
      print('Insufficient balance or invalid amount');
    }
  }
}

// ======================
// Inheritance & Polymorphism Example
// ======================
class Vehicle {
  void start() {
    print('Vehicle starting...');
  }
}

class Car extends Vehicle {
  // Overriding method (Polymorphism)
  @override
  void start() {
    print('Car engine roaring...');
  }
}

class Bike extends Vehicle {
  @override
  void start() {
    print('Bike engine buzzing...');
  }
}

// ======================
// Abstraction Example
// ======================
abstract class Shape {
  // Abstract method
  double area();
  void display();
}

class Circle extends Shape {
  double radius;
  Circle(this.radius);

  @override
  double area() => 3.1416 * radius * radius;

  @override
  void display() => print('Circle area: ${area()}');
}

class Rectangle extends Shape {
  double width, height;
  Rectangle(this.width, this.height);

  @override
  double area() => width * height;

  @override
  void display() => print('Rectangle area: ${area()}');
}

// ======================
// Main Function
// ======================
void main() {
  // Encapsulation
  var account = BankAccount(500);
  account.deposit(150);
  account.withdraw(100);

  print('------------------');

  // Inheritance & Polymorphism
  Vehicle myCar = Car();
  Vehicle myBike =
