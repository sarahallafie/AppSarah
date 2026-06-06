import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/order_model.dart';
import '../database/database_helper.dart';

class OrdersPage extends StatelessWidget {
  final UserModel? currentUser;
  const OrdersPage({super.key, this.currentUser});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: currentUser == null
          ? const Center(child: Text('Login required.'))
          : FutureBuilder<List<OrderModel>>(
              future: DatabaseHelper.instance.getUserOrders(currentUser!.id!),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                final list = snapshot.data!;
                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, index) => ListTile(title: Text(list[index].productName ?? ''), subtitle: Text('Qty: ${list[index].quantity}')),
                );
              },
            ),
    );
  }
}