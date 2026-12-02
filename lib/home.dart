import 'package:material_ui/material_ui.dart';
import 'pizza.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Pizza pizza = Pizza.copy(pizzas[0]);
  List<Pizza> order = [];
  double tip = 0;
  bool delivery = false;

  void updatePizza(Pizza? selected) {
    if (selected != null) {
      setState(() {
        pizza.name = selected.name;
        pizza.price = selected.price;
      });
    }
  }

  void updateSize(String size) {
    setState(() {
      pizza.size = size;
    });
  }

  void updateQuantity(int quantity) {
    setState(() {
      pizza.quantity = quantity;
    });
  }

  void addToOrder() {
    setState(() {
      order.add(Pizza.copy(pizza));
    });
  }

  double getItemsTotal() {
    double total = 0;
    for (Pizza p in order) {
      total += p.getPrice();
    }
    return total;
  }

  double getTipAmount() {
    return getItemsTotal() * tip / 100;
  }

  double getDeliveryFee() {
    return delivery ? 3 : 0;
  }

  double getGrandTotal() {
    return getItemsTotal() + getTipAmount() + getDeliveryFee();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pizza Order')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            MyDropdownMenuWidget(
              selectedPizza: pizza,
              updatePizza: updatePizza,
            ),
            SizeWidget(pizza: pizza, updateSize: updateSize),
            CheckboxListTile(
              title: const Text('Extra cheese (+\$2 each)',
                  style: TextStyle(fontSize: 18.0)),
              value: pizza.extraCheese,
              onChanged: (val) {
                setState(() {
                  pizza.extraCheese = val ?? false;
                });
              },
            ),
            QuantityWidget(pizza: pizza, updateQuantity: updateQuantity),
            const SizedBox(height: 8),
            Text('This pizza: \$${pizza.getPrice().toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 18.0)),
            ElevatedButton(
                onPressed: addToOrder, child: const Text('Add to order')),
            const Divider(),
            const Text('Your order',
                style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold)),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: order.length,
              itemBuilder: (context, index) {
                Pizza p = order[index];
                return ListTile(
                  title: Text('${p.quantity} x ${p.name} (${p.size})'),
                  subtitle: Text(p.extraCheese ? 'Extra cheese' : 'No extras'),
                  trailing: Text('\$${p.getPrice().toStringAsFixed(2)}'),
                );
              },
            ),
            const Divider(),
            Text('Tip: ${tip.round()}%',
                style: const TextStyle(fontSize: 18.0)),
            Slider(
              value: tip,
              min: 0,
              max: 20,
              divisions: 4,
              label: '${tip.round()}%',
              onChanged: (val) {
                setState(() {
                  tip = val;
                });
              },
            ),
            SwitchListTile(
              title: const Text('Delivery (+\$3)',
                  style: TextStyle(fontSize: 18.0)),
              value: delivery,
              onChanged: (val) {
                setState(() {
                  delivery = val;
                });
              },
            ),
            const Divider(),
            Text('Items: \$${getItemsTotal().toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 18.0)),
            Text('Tip: \$${getTipAmount().toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 18.0)),
            Text('Delivery: \$${getDeliveryFee().toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 18.0)),
            Text('Total: \$${getGrandTotal().toStringAsFixed(2)}',
                style: const TextStyle(
                    fontSize: 22.0, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}