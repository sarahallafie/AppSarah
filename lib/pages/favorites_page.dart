import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/product_model.dart';
import '../database/database_helper.dart';

class FavoritesPage extends StatelessWidget {
  final UserModel? currentUser;
  const FavoritesPage({super.key, this.currentUser});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Wishlist')),
      body: currentUser == null
          ? const Center(child: Text('Login required.'))
          : FutureBuilder<List<ProductModel>>(
              future: DatabaseHelper.instance.getFavoriteProducts(currentUser!.id!),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                final list = snapshot.data!;
                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, index) => ListTile(title: Text(list[index].name), trailing: const Icon(Icons.favorite, color: Colors.red)),
                );
              },
            ),
    );
  }
}