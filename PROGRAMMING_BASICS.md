# WHAT IS FLUTTER?

Flutter is Google's open-source UI toolkit for building beautiful, natively compiled applications for mobile, web, and desktop from a single codebase. It uses the Dart programming language.

# PROGRAMMING BASICS

## 1. Variables & Data Types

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

# DART BASICS

## 5. Classes & Objects (OOP)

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

## 6. Collections (List, Map, Set)

Dart provides powerful collection types to store groups of objects.

### Sample Code

```dart
void main() {
  // List: An ordered group of items
  List<String> heroes = ['Batman', 'Superman', 'Wonder Woman'];
  heroes.add('Flash');
  print('First hero: ${heroes[0]}');

  // Set: An unordered collection of unique items
  Set<int> uniqueNumbers = {1, 2, 3, 1};
  print('Unique numbers: $uniqueNumbers'); // {1, 2, 3}

  // Map: Key-value pairs
  Map<String, String> capitals = {
    'USA': 'Washington D.C.',
    'Japan': 'Tokyo',
  };
  capitals['UK'] = 'London';
  print('Capital of Japan: ${capitals['Japan']}');
}
```

## 7. Null Safety

Dart employs sound null safety to prevent null reference errors. Variables are non-nullable by default.

### Sample Code

```dart
void main() {
  // Non-nullable (default) - must have a value
  String name = "Flutter";
  // name = null; // Error!

  // Nullable (using ?)
  String? nickname;
  nickname = null; // Allowed

  // Null-aware operators
  // ?? : Default value if null
  print(nickname ?? "Guest");

  // ?. : Access property only if not null
  print(nickname?.length);
}
```

## 8. Futures & Async/Await

Asynchronous programming allows your program to complete work while waiting for another operation (like a network request) to finish.

### Sample Code

```dart
// A value that will be available in the future
Future<String> fetchUser() async {
  // Simulate network delay
  await Future.delayed(Duration(seconds: 2));
  return "Kevin";
}

void main() async {
  print("Loading...");

  // 'await' pauses execution until the future completes
  String user = await fetchUser();

  print("User loaded: $user");
}
```

# FLUTTER BASICS

## 1. Flutter Setup with IDE

To start developing with Flutter, you need to install the **Flutter SDK** and an IDE like **VS Code** (lightweight) or **Android Studio** (feature-rich).

- **VS Code Extensions**: Install the "Flutter" and "Dart" extensions.
- **Run Check**: Use `flutter doctor` in the terminal to verify your installation.

## 2. Widgets

In Flutter, **almost everything is a Widget**. Layouts, text, buttons, and even padding are widgets. Widgets are nested inside each other to build the UI tree.

## 3. Stateless vs Stateful Widgets

- **StatelessWidget**: Immutable. Its properties can't change over time (e.g., a static Icon or Text).
- **StatefulWidget**: Mutable. Can change its appearance dynamically when the state updates (e.g., a Checkbox or Counter).

### Sample Code

```dart
import 'package:flutter/material.dart';

// Stateless
class MyLabel extends StatelessWidget {
  const MyLabel({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text("Hello");
  }
}

// Stateful
class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => setState(() => count++),
      child: Text("Count: $count"),
    );
  }
}
```

## 4. Material & Cupertino

Flutter supports two main design systems:

- **Material Design**: Android-style widgets (e.g., `MaterialApp`, `Scaffold`, `AppBar`, `ElevatedButton`).
- **Cupertino**: iOS-style widgets (e.g., `CupertinoApp`, `CupertinoNavigationBar`).

## 5. Scaffold & AppBar

`Scaffold` provides the basic visual structure for a material design page.

- **AppBar**: The top toolbar.
- **Body**: The main content area.
- **FloatingActionButton**: A primary action button.

### Sample Code

```dart
Scaffold(
  appBar: AppBar(title: const Text("My App")),
  body: const Center(child: Text("Hello World")),
);
```

## 6. Run App & Hot Reload

- **Run App**: Use `runApp(MyApp())` in `main.dart` to start the application.
- **Hot Reload**: Press the lightning icon (⚡) or `r` in the terminal to instantly see changes without restarting the app. This preserves the current state.

```dart
void main() {
  runApp(MaterialApp(
    home: Scaffold(
      body: const Center(child: Text("Hot Reload works!")),
    ),
  ));
}
```

# UI & LAYOUTS

## 1. Text, Image, & Icon

These are the fundamental building blocks for displaying content.

- **Text**: Displays a string of defined style.
- **Image**: Displays graphical content (from assets or network).
- **Icon**: Displays graphical symbols from a font.

### Sample Code

```dart
Column(
  children: [
    Text("Hello Flutter", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
    Image.network('https://picsum.photos/200'), // Or Image.asset('assets/logo.png')
    Icon(Icons.favorite, color: Colors.red, size: 50),
  ],
)
```

## 2. Row & Column

These are flex widgets used to arrange other widgets in a specific direction.

- **Row**: Arranges children horizontally.
- **Column**: Arranges children vertically.
- **MainAxisAlignment**: Aligns children along the primary axis (horizontal for Row, vertical for Column).
- **CrossAxisAlignment**: Aligns children along the perpendicular axis.

### Sample Code

```dart
Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: const [
    Icon(Icons.star),
    Icon(Icons.star),
    Icon(Icons.star),
  ],
)
```

## 3. Stack

Top-level widget that allows children to overlap each other. Useful for placing text over images or badges on icons. Use `Positioned` to place children at specific coordinates.

### Sample Code

```dart
Stack(
  children: [
    Container(width: 100, height: 100, color: Colors.blue),
    Positioned(
      bottom: 10,
      right: 10,
      child: Text("Overlay", style: TextStyle(color: Colors.white)),
    ),
  ],
)
```

## 4. Padding & Margin

Spacing is crucial for good UI.

- **Padding Widget**: Adds space around its child.
- **Container Margin**: Adds space outside the container's decoration.

### Sample Code

```dart
Padding(
  padding: const EdgeInsets.all(16.0),
  child: Container(
    margin: const EdgeInsets.symmetric(vertical: 10),
    color: Colors.amber,
    child: const Text("Spaced Content"),
  ),
)
```

## 5. MediaQuery & Responsive Design

To build apps that look good on all screen sizes, use `MediaQuery` to get the screen dimensions and adapt accordingly.

### Sample Code

```dart
Widget build(BuildContext context) {
  // Get screen width
  double screenWidth = MediaQuery.of(context).size.width;

  return Container(
    // Responsive width: 50% of screen if wide, else 90%
    width: screenWidth > 600 ? screenWidth * 0.5 : screenWidth * 0.9,
    color: Colors.green,
    child: Text("Current Width: ${screenWidth.toStringAsFixed(1)}"),
  );
}
```

# NAVIGATION (ROUTING)

## 1. Navigator.push & Navigator.pop

Navigation in Flutter is managed by a stack of routes. You "push" a new route onto the stack to move to a new screen, and "pop" it off to go back.

- **Navigator.push**: Navigate to a new screen.
- **Navigator.pop**: Return to the previous screen.

### Sample Code

```dart
// Navigate to SecondScreen
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const SecondScreen()),
);

// Go back to the previous screen
Navigator.pop(context);
```

## 2. Named Routes

Named routes allow navigation by referring to a string identifier (e.g., `'/details'`) instead of constructing the page route each time.

### Setup

```dart
MaterialApp(
  initialRoute: '/',
  routes: {
    '/': (context) => const HomeScreen(),
    '/second': (context) => const SecondScreen(),
  },
);
```

### Usage

```dart
// Navigate using the route name
Navigator.pushNamed(context, '/second');
```

# STATE MANAGEMENT

State management is how you handle data sharing and updates across your app.

## 1. setState (Basic)

`setState` is the default way to manage state in a `StatefulWidget`. It tells Flutter to rebuild the widget tree to reflect changes. Best for simple, ephemeral state (like a toggle or counter) within a single widget.

### Sample Code

```dart
setState(() {
  _counter++;
});
```

## 2. Provider

`Provider` is a popular wrapper around `InheritedWidget` to make state usage easier and more reusable. It follows a "publish-subscribe" and "dependency injection" pattern.

- **ChangeNotifier**: A class that provides change notifications to its listeners.
- **ChangeNotifierProvider**: Provides an instance of a `ChangeNotifier` to its descendants.
- **Consumer** / **Provider.of**: Widgets/methods to listen to changes.

## 3. Riverpod

`Riverpod` is a complete rewrite of `Provider` to make it compile-safe and testable. It doesn't depend on the widget tree, solving many common `Provider` issues.

- **Providers** are declared globally.
- **ConsumerWidget** is used instead of `StatelessWidget` to access providers via a `ref` object.

## 4. Bloc / Cubit

**BLoC** (Business Logic Component) separates presentation from business logic using **Streams**.

- **Cubit**: A simpler version of Bloc that uses functions to emit new states.
- **Bloc**: Event-driven; receives events and transforms them into states.
- **Usage**: Excellent for complex state management where tracking state transitions is critical.

# BONUS TIPS FOR THOSE WHO PURSUE FLUTTER DEVELOPMENT

## API & BACKEND

### 1. REST APIs & HTTP Requests

Mobile apps often communicate with servers to fetch and save data. REST (Representational State Transfer) is a common architectural style for these APIs.

- **Methods**: GET (fetch), POST (send), PUT/PATCH (update), DELETE (remove).
- **Package**: `http` or `dio` are commonly used for making requests.

### Sample Code (using http)

```dart
import 'package:http/http.dart' as http;

Future<void> fetchData() async {
  final response = await http.get(Uri.parse('https://api.example.com/data'));
  if (response.statusCode == 200) {
    print(response.body);
  } else {
    throw Exception('Failed to load data');
  }
}
```

### 2. JSON Parsing

Data from APIs usually comes in JSON format. You need to convert (serialize) JSON into Dart objects and vice-versa.

- **Manual**: Using `jsonDecode(String)` and `Map<String, dynamic>`.
- **Code Generation**: Using `json_serializable` and `freezed` packages to auto-generate serialization code.

### Sample Code

```dart
import 'dart:convert';

// JSON String
String jsonString = '{"name": "Kevin", "age": 30}';

// Parse to Map
Map<String, dynamic> userMap = jsonDecode(jsonString);

print(userMap['name']); // Kevin
```

### 3. Firebase / Supabase

These are Backend-as-a-Service (BaaS) platforms that provide ready-to-use backend features.

- **Firebase**: Google's platform offering Realtime Database, Firestore, Auth, Analytics, etc.
- **Supabase**: An open-source Firebase alternative offering a PostgreSQL database, Auth, Storage, etc.

### 4. Authentication

Managing user identity and access.

- **Flows**: Sign Up, Sign In, Sign Out, Forgot Password.
- **Methods**: Email/Password, Social Auth (Google, Apple), Phone Auth.
- **BaaS**: Both Firebase and Supabase provide easy-to-implement authentication SDKs.

## GIT & GITHUB

### 1. Version Control System

Git is a distributed version control system that tracks changes in any set of files, usually used for coordinating work among programmers collaboratively developing source code during software development.

- **Tracks code changes**: Allows you to see the history of your project and revert to previous versions if needed.
- **Easy team collaboration**: Multiple developers can work on the same project simultaneously without overwriting each other's work (using branches and merging).
- **Secure code backup**: Pushing code to a remote repository (like GitHub) ensures you have a backup of your work.
- **Industry-standard tool**: Git is the standard for version control in the software industry.

### Common Commands

- `git init`: Initialize a new Git repository.
- `git add .`: Stage changes for commit.
- `git commit -m "message"`: Save staged changes to the local repository.
- `git push`: Upload local repository content to a remote repository.
- `git pull`: Fetch and download content from a remote repository and immediately update the local repository to match that content.

# ADVANCED FLUTTER

## 1. Animations

Animations add life to your app and improve user experience.

- **Implicit Animations**: Simple animations using widgets like `AnimatedContainer`, `AnimatedOpacity`.
- **Explicit Animations**: Complex animations requiring an `AnimationController` (e.g., `FadeTransition`, `ScaleTransition`).
- **Hero Animations**: Transitions where a widget "flies" from one screen to another.

## 2. Custom Widgets

While Flutter provides many widgets, you often need to build your own.

- **CustomPainter**: Draw custom shapes and paths on the canvas.
- **RenderObjects**: Creating low-level custom layout and painting logic (highly advanced).
- **Composite Widgets**: Combining existing widgets to create reusable components.

## 3. Performance Optimization

Ensuring your app runs smoothly (60fps).

- **Rebuilds**: Minimizing unnecessary widget rebuilds using `const` constructors and efficient state management.
- **ListView**: Using `ListView.builder` for long lists to lazy-load items.
- **DevTools**: Using Flutter DevTools to profile performance and memory usage.

## 4. Clean Architecture

Structuring your code for scalability, testability, and maintainability. Separation of concerns into layers:

- **Presentation**: UI and State Management (Widgets, BLoCs).
- **Domain**: Business Logic (Use Cases, Entities).
- **Data**: Data Retrieval (Repositories, API, Database).

## 5. App Security

Protecting user data and app integrity.

- **Secure Storage**: detailed storage for sensitive data (tokens).
- **Obfuscation**: Making code difficult to reverse-engineer.
- **SSL Pinning**: preventing Man-in-the-Middle attacks.

# DEPLOYMENT

## 1. App Signing

Before publishing, apps must be digitally signed to verify authenticity.

- **Android**: Generate a Keystore file (.jks) and configure `key.properties`.
- **iOS**: Create Provisioning Profiles and Certificates via Apple Developer Account.

## 2. Play Store (Android)

- **Console**: Google Play Console.
- **Process**: Create app listing, upload AAB (Android App Bundle), set content rating/pricing, and submit for review.
- **Testing**: Internal, Closed, and Open testing tracks available before production.

## 3. App Store (iOS)

- **Console**: App Store Connect.
- **Process**: Archive app in Xcode, upload to TestFlight for testing, prepare store listing (screenshots, description), and submit for review.
- **Review**: Apple's review process is strict regarding guidelines.

## 4. CI/CD (Continuous Integration / Continuous Deployment)

Automating the build and release process.

- **Tools**: Codemagic, GitHub Actions, Bitrise.
- **Benefits**: Automatically run tests, build the app, and deploy to stores on every code push, reducing manual errors.

# CAREER PATH

## 1. Freelancing

Many Flutter developers start or work permanently as freelancers.

- **Platforms**: Upwork, Fiverr, Toptal.
- **Scope**: Building MVP apps for clients, fixing bugs, or adding features to existing apps.
- **Pros**: Flexible schedule, variety of projects.

## 2. Job (Junior ➝ Senior)

The traditional corporate route offers stability and growth.

- **Junior**: Focus on learning, fixing bugs, and implementing small UI features.
- **Mid-Level**: Architecting features, mentoring juniors, and handling state management complex logic.
- **Senior**: System design, performance optimization, CI/CD setup, and leading the mobile team.

## 3. SaaS Apps (Software as a Service)

Building your own products to solve specific problems.

- **Model**: Subscription-based or one-time purchase apps.
- **Examples**: Productivity tools, niche utilities, or B2B solutions.
- **Pros**: Passive income potential and full creative control.

## 4. Startup Founder

Leveraging Flutter's speed to build a startup.

- **Advantage**: Flutter allows for rapid prototyping and MVP development for both iOS and Android simultaneously.
- **Focus**: Validating business ideas quickly with minimal resources before scaling.
