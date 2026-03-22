import 'dart:io'; // Підключаємо бібліотеку для роботи з введенням/виведенням у консолі

// Функція для розрахунку добового споживання одного пристрою
// Параметри: потужність (Вт) та час роботи (год)
// Повертає значення у Вт·год
double calculateDailyConsumption(double power, double hours) {
  return power * hours; // Формула: потужність * час
}

void main() {
  // Заголовок програми
  print("=== Smart Grid: Розподіл енергії ===");

  // Запитуємо у користувача кількість пристроїв
  stdout.write("Введіть кількість пристроїв: ");
  int deviceCount = int.parse(stdin.readLineSync()!);

  // Змінні для накопичення споживання за різними типами енергії
  double electricConsumption = 0; // Електрична енергія
  double thermalConsumption = 0;  // Теплова енергія
  double solarConsumption = 0;    // Сонячна енергія

  // Цикл для введення даних про кожен пристрій
  for (int i = 1; i <= deviceCount; i++) {
    print("\n--- Пристрій $i ---");

    // Введення потужності пристрою
    stdout.write("Потужність (Вт): ");
    double power = double.parse(stdin.readLineSync()!);

    // Введення часу роботи пристрою
    stdout.write("Час роботи (год): ");
    double hours = double.parse(stdin.readLineSync()!);

    // Введення типу енергії (electric/thermal/solar)
    stdout.write("Тип енергії (electric/thermal/solar): ");
    String type = stdin.readLineSync()!.toLowerCase();

    // Виклик функції для розрахунку споживання
    double consumption = calculateDailyConsumption(power, hours);

    // Розподіл споживання за типами енергії
    if (type == "electric") {
      electricConsumption += consumption; // Додаємо до електричної енергії
    } else if (type == "thermal") {
      thermalConsumption += consumption;  // Додаємо до теплової енергії
    } else if (type == "solar") {
      solarConsumption += consumption;    // Додаємо до сонячної енергії
    } else {
      // Якщо користувач ввів неправильний тип
      print("Невідомий тип енергії, дані не враховані.");
    }

    // Виводимо споживання для поточного пристрою
    print("Споживання пристрою $i: $consumption Вт·год");
  }

  // Обчислюємо загальне споживання всіх пристроїв
  double totalConsumption = electricConsumption + thermalConsumption + solarConsumption;

  // Виводимо підсумкову інформацію
  print("\n=== Підсумок Smart Grid ===");
  print("Електрична енергія: $electricConsumption Вт·год");
  print("Теплова енергія: $thermalConsumption Вт·год");
  print("Сонячна енергія: $solarConsumption Вт·год");
  print("Загальне споживання: $totalConsumption Вт·год");

  // Умови для аналізу балансу енергії
  if (solarConsumption > electricConsumption) {
    print("Smart Grid: сонячна енергія покриває більшість потреб.");
  } else if (thermalConsumption > electricConsumption) {
    print("Smart Grid: теплове навантаження домінує, потрібна оптимізація.");
  } else {
    print("Smart Grid: електрична енергія є основним джерелом.");
  }
}
