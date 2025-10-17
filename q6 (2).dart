String reverseString(String text) {
  return text.split('').reversed.join();
}

void main() {
  String word = "Dart";
  print("Reversed String: ${reverseString(word)}");
}