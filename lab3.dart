import 'dart:async';
import 'dart:convert';
import 'dart:async';

// =======================
// Exercise 1
// Product Model & Repository
// =======================

class Product {
  final int id;
  final String name;
  final double price;

  Product(this.id, this.name, this.price);

  @override
  String toString() => 'Product(id: $id, name: $name, price: $price)';
}

class ProductRepository {
  final List<Product> _products = [
    Product(1, 'Laptop', 1500),
    Product(2, 'Mouse', 20),
  ];

  final _controller = StreamController<Product>.broadcast();

  Future<List<Product>> getAll() async {
    await Future.delayed(Duration(milliseconds: 300));
    return _products;
  }

  Stream<Product> liveAdded() => _controller.stream;

  void add(Product product) {
    _products.add(product);
    _controller.add(product);
  }
}

// =======================
// Exercise 2
// User Repository with JSON
// =======================

class User {
  final String name;
  final String email;

  User(this.name, this.email);

  factory User.fromJson(Map<String, dynamic> json) {
    return User(json['name'], json['email']);
  }

  @override
  String toString() => 'User(name: $name, email: $email)';
}

Future<List<User>> fetchUsers() async {
  final jsonString = '''
  [
    {"name": "Alice", "email": "alice@mail.com"},
    {"name": "Bob", "email": "bob@mail.com"}
  ]
  ''';

  await Future.delayed(Duration(milliseconds: 300));

  final List data = json.decode(jsonString);
  return data.map((e) => User.fromJson(e)).toList();
}

// =======================
// Exercise 3
// Async + Microtask Debugging
// =======================

void microtaskDemo() {
  print('Start');

  scheduleMicrotask(() {
    print('Microtask');
  });

  Future(() {
    print('Event queue');
  });

  print('End');
}

// =======================
// Exercise 4
// Stream Transformation
// =======================

void streamTransformDemo() {
  Stream.fromIterable([
    1,
    2,
    3,
    4,
    5,
  ]).map((x) => x * x).where((x) => x % 2 == 0).listen((value) {
    print('Stream value: $value');
  });
}

// =======================
// Exercise 5
// Factory Constructor & Cache
// =======================

class Settings {
  static final Settings _instance = Settings._internal();

  Settings._internal();

  factory Settings() {
    return _instance;
  }
}

// =======================
// Main
// =======================

Future<void> main() async {
  print('=== Exercise 1 ===');
  final repo = ProductRepository();

  repo.liveAdded().listen((p) {
    print('New product added: $p');
  });

  final products = await repo.getAll();
  print('All products: $products');

  repo.add(Product(3, 'Keyboard', 50));

  print('\n=== Exercise 2 ===');
  final users = await fetchUsers();
  users.forEach(print);

  print('\n=== Exercise 3 ===');
  microtaskDemo();

  await Future.delayed(Duration(milliseconds: 100));

  print('\n=== Exercise 4 ===');
  streamTransformDemo();

  await Future.delayed(Duration(milliseconds: 100));

  print('\n=== Exercise 5 ===');
  final a = Settings();
  final b = Settings();
  print('Same instance: ${identical(a, b)}');
}
