import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../Sections/OrderCategoryCafe.dart';
import 'package:flutter/foundation.dart';

class DataCafe extends StatelessWidget {
  DataCafe({super.key});

  final List<Map<String, dynamic>> cafeData = [
    {
      "name": "Espresso",
      "price": "\$2.50",
      "image":
          "https://img.freepik.com/free-photo/cup-coffee-table-grey-background_1220-7312.jpg?semt=ais_incoming&w=740&q=80",
    },
    {
      "name": "Cappuccino",
      "price": "\$3.50",
      "image":
          "https://www.livingnorth.com/images/media/articles/food-and-drink/eat-and-drink/coffee.png?",
    },
    {
      "name": "Latte",
      "price": "\$4.00",
      "image":
          "https://fnb.coffee/wp-content/uploads/2024/11/Delicious-Latte-Coffee.webp",
    },
    {
      "name": "Mocha",
      "price": "\$4.50",
      "image":
          "https://static.vecteezy.com/system/resources/previews/069/585/253/large_2x/matcha-latte-art-with-green-tea-powder-on-wooden-tray-photo.jpg",
    },
    {
      "name": "Americano",
      "price": "\$3.00",
      "image":
          "https://majestycoffee.com/cdn/shop/articles/americano_b74a8154-454b-4f74-9a6c-95fbc4152ed3_1024x.jpg?v=1684048195",
    },
    {
      "name": "Macchiato",
      "price": "\$4.25",
      "image":
          "https://media.istockphoto.com/id/505168330/de/foto/tasse-caf%C3%A9-latte-macchiato-mit-kaffeebohnen-und-zimt.jpg?s=612x612&w=0&k=20&c=sTGL_8pXFroBXotCW4KcGCjLf5X1Prs0jh6hqdPc2FI=",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: cafeData.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: kIsWeb? 4:2, // 2 items per row
        crossAxisSpacing: 12, // Space between columns
        mainAxisSpacing: 12, // Space between rows
        childAspectRatio: 0.85, // Adjust this to match card height
      ),
      itemBuilder: (context, index) {
        final item = cafeData[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(
              20,
            ), // Large rounded corners like image
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Get.to(() => DetailScreen(), arguments: item);
                    },
                    child: Image.network(
                      item['image'],
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              // 2. Text Area
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['name'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['price'],
                      style: const TextStyle(
                        color: Colors.brown, // Brownish price like the image
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
