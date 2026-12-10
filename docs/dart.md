# Lab 2: Dart exercises (DartPad)

## Exercise 1: price function with named parameters

```dart
void price({
  required double unit,
  required int quantity,
  double discount = 0,
}) {
  double total = unit * quantity - discount;
  print('Total: $total');
}

void main() {
  price(unit: 100, quantity: 3);
  price(unit: 50.5, quantity: 4, discount: 10);
  price(quantity: 2, unit: 200, discount: 25);
}
```

**Output:** `Total: 300.0`, `Total: 192.0`, `Total: 375.0`

**Explanation:** `unit` and `quantity` are `required` named parameters, so the caller must provide them. `discount` has a default value of 0, so the first call uses the default discount.

## Exercise 2: findTown with null safety

```dart
String? findTown(String code) {
  if (code == 'YDE') return 'Yaoundé';
  if (code == 'DLA') return 'Douala';
  return null;
}

void main() {
  print(findTown('YDE') ?? 'Unknown town');
  print(findTown('XXX') ?? 'Unknown town');
}
```

**Output:** `Yaoundé`, `Unknown town`

**Explanation:** The return type `String?` allows `null`. The `??` operator gives a default text when the result is null, so the program does not crash.

## Exercise 3: where, map and fold

```dart
void main() {
  List<int> prices = [250, 600, 480, 900, 750];

  // prices above 500
  var above500 = prices.where((p) => p > 500).toList();
  print('Above 500: $above500');

  // prices increased by 10 percent
  var increased = prices.map((p) => p * 1.1).toList();
  print('Increased by 10%: $increased');

  // total
  int total = prices.fold(0, (sum, p) => sum + p);
  print('Total: $total');
}
```

**Output:** `Above 500: [600, 900, 750]`, the prices multiplied by 1.1, and `Total: 2980`

**Explanation:** `where` keeps only the prices that pass the test, `map` transforms every price, and `fold` combines the whole list into one value (the total), starting from 0.

## Exercise 4: Product class and async function

```dart
class Product {
  final String name;
  final double price;

  const Product(this.name, this.price);

  // getter: price with 10% tax
  double get priceWithTax => price * 1.1;

  String describe() {
    return '$name costs $price (with tax: $priceWithTax)';
  }
}

Future<String> loadMessage() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Data loaded after 1 second';
}

void main() async {
  const p = Product('Phone', 500);
  print(p.describe());

  String message = await loadMessage();
  print(message);
}
```

**Output:** the product description immediately, then `Data loaded after 1 second` after about one second.

**Explanation:** The `const` constructor needs `final` fields, so the object never changes. The getter is used like a field. `async` and `await` let the function wait one second without freezing the app, and it returns a `Future<String>`.
