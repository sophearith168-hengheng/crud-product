import 'dart:io';
import 'package:lab_arr/lab_arr.dart';

void main() {
  final App app = App();
  app.startApp();

  while (true) {
    print('\n========== Product Management ==========');
    print('1. Show All Products');
    print('2. View Product');
    print('3. Add New');
    print('4. Delete Product');
    print('5. Update Product');
    print('6. Exit');
    stdout.write('Choose an option above: ');

    String? opt = stdin.readLineSync();

    switch (opt) {
      case '1':
        app.showProducts();
        break;
      case '2':
        stdout.write('Enter product # to view: ');
        int idx = (int.tryParse(stdin.readLineSync() ?? '') ?? 0) - 1;
        app.viewProduct(idx);
        break;
      case '3':
        app.addProduct();
        break;
      case '4':
        stdout.write('Enter product # to delete: ');
        int delIdx = (int.tryParse(stdin.readLineSync() ?? '') ?? 0) - 1;
        app.deleteProduct(delIdx);
        break;
      case '5':
        stdout.write('Enter product # to update: ');
        int upIdx = (int.tryParse(stdin.readLineSync() ?? '') ?? 0) - 1;
        app.updateProduct(upIdx);
        break;
      case '6':
        print('Goodbye teacher!!');
        exit(0);
      default:
        print('Invalid option, try again.');
    }
  }
}
