import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Sections/OrderCategoryCafe.dart';

class FoodData extends StatelessWidget {
  FoodData({super.key});

  final List<Map<String, dynamic>> Fooddata = [
    {
      "name": "Grilled Chicken Sandwich",
      "price": "\$5.50",
      "image":
          "https://www.cucinabyelena.com/wp-content/uploads/2024/03/Ultimate-Grilled-Chicken-Sandwich-Recipe-24.jpg",
      "category": "Sandwich",
    },
    {
      "name": "Avocado Toast",
      "price": "\$4.80",
      "image":
          "https://www.allrecipes.com/thmb/8NccFzsaq0_OZPDKmf7Yee-aG78=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/AvocadoToastwithEggFranceC4x3-bb87e3bbf1944657b7db35f1383fabdb.jpg",
      "category": "Breakfast",
    },
    {
      "name": "Butter Croissant",
      "price": "\$3.20",
      "image": "https://www.lalevain.com/wp-content/uploads/2021/11/Xsant.jpg",
      "category": "Pastry",
    },
    {
      "name": "Classic Beef Burger",
      "price": "\$7.20",
      "image":
          "https://www.allrecipes.com/thmb/5JVfA7MxfTUPfRerQMdF-nGKsLY=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/25473-the-perfect-basic-burger-DDMFS-4x3-56eaba3833fd4a26a82755bcd0be0c54.jpg",
      "category": "Burger",
    },
    {
      "name": "Tuna Melt Sandwich",
      "price": "\$5.90",
      "image":
          "https://www.acouplecooks.com/wp-content/uploads/2020/10/Tuna-Melt-059.jpg",
      "category": "Sandwich",
    },
    {
      "name": "Crispy French Fries",
      "price": "\$3.50",
      "image":
          "https://www.allrecipes.com/thmb/8_B6OD1w6h1V0zPi8KAGzD41Kzs=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/50223-homemade-crispy-seasoned-french-fries-VAT-Beauty-4x3-789ecb2eaed34d6e879b9a93dd56a50a.jpg",
      "category": "Side",
    },
    {
      "name": "Greek Salad",
      "price": "\$6.50",
      "image":
          "https://theplantbasedschool.com/wp-content/uploads/2022/08/Greek-salad-new-1.jpg",
      "category": "Salad",
    },
    {
      "name": "Cheese Panini",
      "price": "\$5.80",
      "image":
          "https://assets.wsimgs.com/wsimgs/rk/images/dp/recipe/202545/0003/img118l.jpg",
      "category": "Sandwich",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: Fooddata.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 items per row
        crossAxisSpacing: 12, // Space between columns
        mainAxisSpacing: 12, // Space between rows
        childAspectRatio: 0.85, // Adjust this to match card height
      ),
      itemBuilder: (context, index) {
        final item = Fooddata[index];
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
