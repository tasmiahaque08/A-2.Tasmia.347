import 'dart:io';

void main() {
  print('Simple Calculator (type "q" at any prompt to quit)');

  while (true) {

    stdout.write('\nEnter first number: ');
    String? s1 = stdin.readLineSync();
    if (s1 == null) continue;
    if (s1.trim().toLowerCase() == 'q') break;
    double? a = double.tryParse(s1.trim());
    if (a == null) {
      print('Invalid number. Please enter a valid number (e.g. 12.5).');
      continue;
    }

    
    stdout.write('Enter operator (+, -, *, /): ');
    String? op = stdin.readLineSync();
    if (op == null) continue;
    op = op.trim();
    if (op.toLowerCase() == 'q') break;
    if (!['+', '-', '*', '/'].contains(op)) {
      print('Invalid operator. Choose one of +, -, *, /.');
      continue;
    }

    
    stdout.write('Enter second number: ');
    String? s2 = stdin.readLineSync();
    if (s2 == null) continue;
    if (s2.trim().toLowerCase() == 'q') break;
    double? b = double.tryParse(s2.trim());
    if (b == null) {
      print('Invalid number. Please enter a valid number.');
      continue;
    }


    double result;
    switch (op) {
      case '+':
        result = a + b;
        break;
      case '-':
        result = a - b;
        break;
      case '*':
        result = a * b;
        break;
      case '/':
        if (b == 0) {
          print('Error: Division by zero is not allowed.');
          continue;
        }
        result = a / b;
        break;
      default:
        print('Unexpected operator error.');
        continue;
    }


    String formatNum(double x) => x % 1 == 0 ? x.toInt().toString() : x.toString();
    print('Result: ${formatNum(a)} $op ${formatNum(b)} = ${formatNum(result)}');


    stdout.write('\nPress Enter to continue or type "q" to quit: ');
    String? cont = stdin.readLineSync();
    if (cont != null && cont.trim().toLowerCase() == 'q') break;
  }

  print('\nGoodbye!');
}
