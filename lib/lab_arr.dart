import 'dart:io';
import 'package:lab_arr/helper/tableview.dart';

class App {
  List<Map<String, dynamic>> products = [];
  TableView tableView = TableView();

  void startApp() {
    products = [
      {'name': 'Coca', 'price': 1.5, 'stock': 20},
      {'name': 'Pepsi', 'price': 1.25, 'stock': 50},
      {'name': 'Sprite', 'price': 1.0, 'stock': 200},
    ];
  }

  void showProducts() {
    final headers = ['#', 'Name', 'Price', 'Stock'];
    final rows = products.asMap().entries.map((entry) {
      int idx = entry.key;
      Map p = entry.value;
      return ['${idx + 1}', '${p['name']}', '\$${p['price']}', '${p['stock']}'];
    }).toList();

    tableView.displayTable(
      headers,
      rows,
      numericColumns: [true, false, true, true],
    );
  }

  void viewProduct(int index) {
    if (index < 0 || index >= products.length) {
      print('Invalid product index.');
      return;
    }
    final p = products[index];
    final headers = ['#', 'Name', 'Price', 'Stock'];
    final rows = [
      ['${index + 1}', '${p['name']}', '\$${p['price']}', '${p['stock']}'],
    ];
    tableView.displayTable(
      headers,
      rows,
      numericColumns: [true, false, true, true],
    );
  }

  void addProduct() {
    stdout.write('Enter product name: ');
    String name = stdin.readLineSync() ?? '';
    stdout.write('Enter product price: ');
    double price = double.tryParse(stdin.readLineSync() ?? '0') ?? 0.0;
    stdout.write('Enter product stock: ');
    int stock = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;

    products.add({'name': name, 'price': price, 'stock': stock});
    print('Product added successfully!');
  }

  void deleteProduct(int index) {
    if (index >= 0 && index < products.length) {
      var removed = products.removeAt(index);
      print('Deleted: ${removed['name']}');
    } else {
      print('Invalid index.');
    }
  }

  void updateProduct(int index) {
    if (index < 0 || index >= products.length) {
      print('Invalid index.');
      return;
    }
    print(
      'Updating ${products[index]['name']} (Leave blank to keep current value)',
    );

    stdout.write('New name: ');
    String? name = stdin.readLineSync();
    if (name != null && name.isNotEmpty) products[index]['name'] = name;

    stdout.write('New price: ');
    String? priceStr = stdin.readLineSync();
    if (priceStr != null && priceStr.isNotEmpty) {
      products[index]['price'] =
          double.tryParse(priceStr) ?? products[index]['price'];
    }

    stdout.write('New stock: ');
    String? stockStr = stdin.readLineSync();
    if (stockStr != null && stockStr.isNotEmpty) {
      products[index]['stock'] =
          int.tryParse(stockStr) ?? products[index]['stock'];
    }
    print('Product updated!');
  }
}
