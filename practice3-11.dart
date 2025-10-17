void createUser(String name, int age, {bool isActive = true}) {
  print("Name: $name, Age: $age, Active: $isActive");
}

void main() {
  createUser("Tasmia", 23);
  createUser("John", 30, isActive: false);
}
