import 'package:material_ui/material_ui.dart';

// A list of pizza objects.
List<Pizza> pizzas = [
  Pizza('Margherita', 8),
  Pizza('Pepperoni', 10),
  Pizza('Veggie', 9),
  Pizza('BBQ Chicken', 11)
];

class Pizza {
  String name;
  int price;
  String size = 'S';
  bool extraCheese = false;
  int quantity = 1;

  Pizza(this.name, this.price);

  Pizza.copy(Pizza other)
      : name = other.name,
        price = other.price,
        size = other.size,
        extraCheese = other.extraCheese,
        quantity = other.quantity;

  @override
  String toString() {
    return '$name Price: \$$price';
  }

  double getPrice() {
    double multiplier = 1;
    if (size == 'M') {
      multiplier = 1.5;
    } else if (size == 'L') {
      multiplier = 2;
    }
    double cheeseAmount = extraCheese ? 2 : 0;
    return (price * multiplier + cheeseAmount) * quantity;
  }
}

class MyDropdownMenuWidget extends StatelessWidget {
  const MyDropdownMenuWidget({
    required this.selectedPizza,
    required this.updatePizza,
    super.key,
  });

  final Pizza selectedPizza;
  final Function(Pizza?) updatePizza;

  @override
  Widget build(BuildContext context) {
    return DropdownMenu<Pizza>(
      width: 250.0,
      initialSelection: selectedPizza,
      onSelected: updatePizza,
      dropdownMenuEntries: pizzas.map<DropdownMenuEntry<Pizza>>((Pizza pizza) {
        return DropdownMenuEntry(value: pizza, label: pizza.toString());
      }).toList(),
    );
  }
}

class SizeWidget extends StatelessWidget {
  const SizeWidget({
    required this.pizza,
    required this.updateSize,
    super.key,
  });

  final Pizza pizza;
  final Function(String) updateSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Size', style: TextStyle(fontSize: 18.0)),
        Radio<String>(
          value: 'S',
          groupValue: pizza.size,
          onChanged: (val) {
            if (val != null) updateSize(val);
          },
        ),
        const Text('S', style: TextStyle(fontSize: 18.0)),
        Radio<String>(
          value: 'M',
          groupValue: pizza.size,
          // ignore: deprecated_member_use
          onChanged: (val) {
            if (val != null) updateSize(val);
          },
        ),
        const Text('M', style: TextStyle(fontSize: 18.0)),
        Radio<String>(
          value: 'L',
          // ignore: deprecated_member_use
          groupValue: pizza.size,
          // ignore: deprecated_member_use
          onChanged: (val) {
            if (val != null) updateSize(val);
          },
        ),
        const Text('L', style: TextStyle(fontSize: 18.0)),
      ],
    );
  }
}

class QuantityWidget extends StatelessWidget {
  const QuantityWidget({
    required this.pizza,
    required this.updateQuantity,
    super.key,
  });

  final Pizza pizza;
  final Function(int) updateQuantity;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Quantity', style: TextStyle(fontSize: 18.0)),
        IconButton(
          icon: const Icon(Icons.remove),
          onPressed: () {
            if (pizza.quantity > 1) {
              updateQuantity(pizza.quantity - 1);
            }
          },
        ),
        Text('${pizza.quantity}', style: const TextStyle(fontSize: 18.0)),
        IconButton(
          icon: const Icon(Icons.add),
          onPressed: () {
            updateQuantity(pizza.quantity + 1);
          },
        ),
      ],
    );
  }
}