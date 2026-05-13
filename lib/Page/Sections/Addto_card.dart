import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'PaymentOrder.dart';

class AddtoCard extends StatefulWidget {
  const AddtoCard({super.key});

  @override
  State<AddtoCard> createState() => _AddtoCardState();
}

class _AddtoCardState extends State<AddtoCard> {
  int count = 1;
  final items_data = Get.arguments;
  @override
  Widget build(BuildContext context) {
    final double price =
        double.tryParse(
          items_data["price"].toString().replaceAll(RegExp(r'[^0-9.]'), ''),
        ) ??
        0.0;
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          items_data["name"],
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.brown,
      ),
      body: Center(
        child: Card(
          elevation: 8,
          margin: const EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    items_data["image"] ?? "",
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  items_data["name"] ?? "No name",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                // ✅ Dynamic Price
                Text(
                  items_data["price"],
                  style: const TextStyle(fontSize: 18, color: Colors.grey),
                ),

                const SizedBox(height: 15),

                // Counter
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () {
                        if (count > 0) {
                          setState(() => count--);
                        }
                      },
                      icon: const Icon(
                        Icons.remove_circle,
                        color: Colors.red,
                        size: 30,
                      ),
                    ),
                    Text(
                      count.toString(),
                      style: const TextStyle(fontSize: 20),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() => count++);
                      },
                      icon: const Icon(
                        Icons.add_circle,
                        color: Colors.green,
                        size: 30,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                Text(
                  "Total: \$${(count * price).toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                // ✅ Order Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.to(Paymentorder());
                    },
                    child: const Text("Order Now"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
