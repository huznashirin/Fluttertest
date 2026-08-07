import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// Main application widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Two Row Product Grid',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ProductGridScreen(),
    );
  }
}

/// Product model
class Product {
  final String name;
  final double price;
  final String imageUrl;
  final double stock;

  Product({
    required this.name,
    required this.price,
    required this.imageUrl,
  });
}
class ProductGridScreen extends StatelessWidget {
  const ProductGridScreen({super.key});

  final List<Product> products = const [
    Product(
        name: 'Laptop',
        price: 79449.99,
        stock: 4,
        imageUrl:
            'https://www.pexels.com/search/laptop/'),
    Product(
        name: 'Headphones',
        price: 593.99,
        stock: 3,
        imageUrl:
            'https://www.bing.com/images/search?view=detailV2&ccid=uh8uCEnH&id=3DB0E7E80240487643FFC9BA617CDA3D943CC01F&thid=OIP.uh8uCEnHt2jy7e1dgcmfYgHaHa&mediaurl=https%3a%2f%2fi5.walmartimages.com%2fseo%2fVILINICE-Noise-Cancelling-Headphones-Wireless-Bluetooth-Over-Ear-Headphones-with-Microphone-Black-Q8_b994b99c-835f-42fc-8094-9f6be0f9273b.be59955399cdbd1c25011d4a4251ba9b.jpeg&exph=1600&expw=1600&q=headphones&FORM=IRPRST&ck=5AE07A17C9953C6747D5F7079D9357F1&selectedIndex=0&itb=0'),
    Product(
        name: 'Watch',
        price: 1500.99,
        stock: 4,
        imageUrl:
            'https://www.bing.com/images/search?view=detailV2&ccid=xNx2%2baJL&id=5AAD893683E81DC69EC869F374C6B421379620F9&thid=OIP.xNx2-aJLplkBRWxY4WJ7NAHaHa&mediaurl=https%3a%2f%2fstore.storeimages.cdn-apple.com%2f4982%2fas-images.apple.com%2fis%2f45-cell-alum-silver-sport-band-storm-blue-s9%3fwid%3d2000%26hei%3d2000%26fmt%3djpeg%26qlt%3d95%26.v%3d1693325586544&exph=2000&expw=2000&q=watch&FORM=IRPRST&ck=5083FDA99331E7CE75D55E0DFA95D44F&selectedIndex=1&itb=0'),        
    
  ];

  @override
  Widget build(BuildContext context) {
    // Handle empty product list
    if (products.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Products')),
        body: const Center(child: Text('No products available')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Two columns (two items per row)
            crossAxisSpacing: 8.0,
            mainAxisSpacing: 8.0,
            childAspectRatio: 0.75, // Adjust height/width ratio
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return ProductCard(product: product);
          },
        ),
      ),
    );
  }
}

/// Widget to display a single product card
class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Product image
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
              child: Image.network(
                product.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image, size: 50),
              ),
            ),
          ),
          // Product details
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text('\$${product.price.toStringAsFixed(2)}',
                    style: const TextStyle(color: Colors.green)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
