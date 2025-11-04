import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../widgets/product_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // sample data statis
    final categories = ['Atasan', 'Bawahan', 'Sepatu', 'Aksesoris'];
    final products = List.generate(
      6,
      (i) => {
        'name': 'Produk ${i + 1}',
        'price': (50 + i * 10).toString(),
        'image': 'assets/images/sample_product.jpg',
        'desc': 'Deskripsi singkat untuk produk ${i + 1}.'
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Toko Fashion'),
        actions: [
          IconButton(onPressed: () => Get.toNamed(Routes.PROFILE), icon: const Icon(Icons.person)),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Banner
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset('assets/images/banner.png', height: 140, width: double.infinity, fit: BoxFit.cover),
              ),
              const SizedBox(height: 16),
              // Kategori
              const Text('Kategori', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              SizedBox(
                height: 70,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (c, i) => Column(
                    children: [
                      CircleAvatar(radius: 24, child: Text(categories[i][0])),
                      const SizedBox(height: 6),
                      Text(categories[i]),
                    ],
                  ),
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemCount: categories.length,
                ),
              ),
              const SizedBox(height: 16),
              const Text('Produk Populer', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              GridView.builder(
                itemCount: products.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemBuilder: (context, index) {
                  final p = products[index];
                  return ProductCard(
                    name: p['name']!,
                    price: p['price']!,
                    image: p['image']!,
                    onTap: () => Get.toNamed(Routes.PRODUCT, arguments: p),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}