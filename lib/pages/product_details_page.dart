import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../models/user_model.dart';
import '../models/order_model.dart';
import '../database/database_helper.dart';
import '../widgets/custom_button.dart';
import 'login_page.dart';

class ProductDetailsPage extends StatelessWidget {
  final ProductModel product;
  final UserModel? currentUser;

  const ProductDetailsPage({
    super.key,
    required this.product,
    this.currentUser,
  });

  void _order(BuildContext context) async {
    // إذا حاول الضغط على Buy Now وهو زائر، يحول فوراً إلى صفحة Login كما طلبتِ تماماً
    if (currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please log in to complete your purchase.'),
        ),
      );
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
      return;
    }
    await DatabaseHelper.instance.addOrder(
      OrderModel(userId: currentUser!.id!, productId: product.id!, quantity: 1),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Ordered Successfully! Check your cart.')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Column(
        children: [
          Image.asset(
            product.image,
            height: 260,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '\$${product.price}',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Color(0xFFF5B612),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  product.description,
                  style: const TextStyle(color: Colors.grey, height: 1.4),
                ),
              ],
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: CustomButton(
              text: 'Buy Now',
              onPressed: () => _order(context),
            ),
          ),
        ],
      ),
    );
  }
}
