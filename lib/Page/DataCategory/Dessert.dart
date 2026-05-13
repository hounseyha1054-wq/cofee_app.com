import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Sections/OrderCategoryCafe.dart';
import 'package:flutter/foundation.dart';

class DessertData extends StatelessWidget {
  DessertData({super.key});

  final List<Map<String, dynamic>> DessertDatas = [
    {
      "name": "Chocolate Brownie",
      "price": "\$4.50",
      "image":
          "https://img.delicious.com.au/_JlxrUIt/del/2017/04/chocolate-brownies-44943-3.jpg",
    },
    {
      "name": "Classic Cheesecake",
      "price": "\$5.20",
      "image":
          "https://www.allrecipes.com/thmb/IsIVofRRaO-P0Iv_3sUaSNkwWE8=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/Easy-Classic-Cheesecake2-2814f4f9999943688d54f103a13919b8.jpg",
    },
    {
      "name": "Tiramisu",
      "price": "\$5.80",
      "image":
          "https://mediterraneantaste.com/wp-content/uploads/2023/11/tiramisu-4583.jpg",
    },
    {
      "name": "Red Velvet Cake",
      "price": "\$6.00",
      "image":
          "https://www.simplytrinicooking.com/wp-content/uploads/red-velvet-cake.jpg",
    },
    {
      "name": "Croissant with Nutella",
      "price": "\$3.90",
      "image":
          "https://shwetainthekitchen.com/wp-content/uploads/2022/12/nutella-croissants.jpg",
    },
    {
      "name": "Blueberry Muffin",
      "price": "\$3.50",
      "image":
          "https://thefirstyearblog.com/wp-content/uploads/2026/01/Healthy-Blueberry-Muffins-Square-2026.png",
    },
    {
      "name": "Carrot Cake",
      "price": "\$5.50",
      "image":
          "https://www.wholesomeyum.com/wp-content/uploads/2022/04/wholesomeyum-Keto-Carrot-Cake-21.jpg",
    },
    {
      "name": "Chocolate Chip Cookie",
      "price": "\$2.80",
      "image":
          "https://images.aws.nestle.recipes/resized/5b069c3ed2feea79377014f6766fcd49_Original_NTH_Chocolate_Chip_Cookie_448_448.jpg",
    },
    {
      "name": "Lemon Tart",
      "price": "\$4.80",
      "image":
          "https://happyvegannie.com/wp-content/uploads/2024/07/vegan-lemon-tarts-1200x1200-1-1.jpg",
    },
    {
      "name": "Matcha Cheesecake",
      "price": "\$6.20",
      "image":
          "https://cdn.shopify.com/s/files/1/0025/7808/8054/files/20251020100232-ad2.webp?v=1760954554&width=1600&height=900",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: DessertDatas.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: kIsWeb?4:2, // 2 items per row
        crossAxisSpacing: 12, // Space between columns
        mainAxisSpacing: 12, // Space between rows
        childAspectRatio: 0.85, // Adjust this to match card height
      ),
      itemBuilder: (context, index) {
        final item = DessertDatas[index];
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



