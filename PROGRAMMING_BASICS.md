# Programming Basics (Dart)

This guide covers the fundamental concepts of programming using the Dart language, which is used in this Flutter project.

## 1. Variables

Variables are containers for storing data values. Dart is a statically typed language, meaning variables can have specific types (like `int`, `String`), or you can use `var` to let concise generic types be inferred.

### Sample Code

```dart
void main() {
  // Explicitly typed variables
  int age = 30;
  double height = 5.9;
  String name = "Flutter Dev";
  bool isLearning = true;

  // Type inference (Dart figures out the type)
  var task = "Learn Dart";

  // Constants (value cannot change)
  const pi = 3.14159;
  final now = DateTime.now(); // Runtime constant

  print('Name: $name, Age: $age');
}
```

## 2. Conditions (Control Flow)

Conditions allow your program to make decisions based on whether a statement is true or false.

### Sample Code

```dart
void main() {
  int score = 85;

  // If-Else statement
  if (score >= 90) {
    print("Grade: A");
  } else if (score >= 80) {
    print("Grade: B");
  } else {
    print("Grade: C");
  }

  // Switch statement
  String status = "pending";
  switch (status) {
    case "open":
      print("Task is open");
      break;
    case "pending":
      print("Task is pending");
      break;
    default:
      print("Unknown status");
  }
}
```

## 3. Loops

Loops are used to repeat a block of code multiple times.

### Sample Code

```dart
void main() {
  // For Loop
  for (int i = 0; i < 5; i++) {
    print("Count: $i");
  }

  // While Loop
  int count = 0;
  while (count < 3) {
    print("While loop count: $count");
    count++;
  }

  // Iterating over a list
  List<String> fruits = ['Apple', 'Banana', 'Orange'];
  for (var fruit in fruits) {
    print(fruit);
  }
}
```

## 4. Functions

Functions are blocks of code designed to perform a particular task. They help organize code into reusable pieces.

### Sample Code

```dart
// A simple function returning a value
int add(int a, int b) {
  return a + b;
}

// Function with named parameters (optional by default, strictly required with 'required')
void greet({required String name, String greeting = "Hello"}) {
  print("$greeting, $name!");
}

// Arrow function syntax for one-liners
double multiply(double a, double b) => a * b;

void main() {
  int sum = add(10, 5);
  print("Sum: $sum");

  greet(name: "Kevin");

  print("Product: ${multiply(4.0, 2.5)}");
}
```

## 5. OOP Concepts

Object-Oriented Programming (OOP) is about creating "objects" that contain both data (attributes) and methods (functions). Dart is an OOP language.

### Sample Code

```dart
// Class definition
class Task {
  String title;
  bool isCompleted;

  // Constructor
  Task(this.title, {this.isCompleted = false});

  // Method
  void complete() {
    isCompleted = true;
    print("Task '$title' marked as completed.");
  }
}

// Inheritance
class UrgentTask extends Task {
  DateTime deadline;

  UrgentTask(String title, this.deadline) : super(title);

  @override
  void complete() {
    super.complete();
    print("Urgent task finished before $deadline!");
  }
}

void main() {
  // Creating an object
  var myTask = Task("Learn OOP");
  myTask.complete();

  // Using inheritance
  var urgent = UrgentTask("Fix Bugs", DateTime.now().add(Duration(hours: 2)));
  urgent.complete();
}
```
