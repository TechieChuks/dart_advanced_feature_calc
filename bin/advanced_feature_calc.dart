import 'dart:io';

void main() {
  List<String> history = [];
  bool continueCalc = true;

  while (continueCalc) {
    try {
      stdout.write("Enter numbers separated by space: ");
      String input = stdin.readLineSync()!;
      List<double> numbers = input
          .split(" ")
          .map((e) => double.parse(e))
          .toList();

      double sum = numbers.reduce((a, b) => a + b);
      double product = numbers.reduce((a, b) => a * b);

      print("Sum: $sum");
      print("Product: $product");

      history.add("Numbers: $input | Sum: $sum | Product: $product");

      stdout.write("Do you want to view history? (y/n): ");
      String? h = stdin.readLineSync();
      if (h != null && h.toLowerCase() == 'y') {
        print("History:");
        history.forEach(print);
      }
    } catch (e) {
      print("Error: $e");
    }

    stdout.write("Perform another operation? (y/n): ");
    String? answer = stdin.readLineSync();
    if (answer == null || answer.toLowerCase() != 'y') {
      continueCalc = false;
    }
  }

  print("Thank you for using the advanced calculator!");
}
