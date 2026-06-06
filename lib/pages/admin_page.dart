import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/product_model.dart';
import '../models/order_model.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';
import 'login_page.dart';
import 'edit_product_page.dart'; // 1. تأكدي من استيراد صفحة التعديل هنا

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  final _name = TextEditingController();
  final _price = TextEditingController();
  final _desc = TextEditingController();
  
  List<ProductModel> _items = [];
  List<OrderModel> _orders = [];

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  void _refresh() async {
    final i = await DatabaseHelper.instance.getAllProducts();
    final o = await DatabaseHelper.instance.getAllOrders();
    setState(() { 
      _items = i; 
      _orders = o; 
    });
  }

  void _save() async {
    if (_name.text.isNotEmpty && _price.text.isNotEmpty) {
      await DatabaseHelper.instance.addProduct(ProductModel(
        name: _name.text,
        price: double.parse(_price.text),
        oldPrice: double.parse(_price.text) + 30.0,
        // تم تعديل الرابط إلى مسار صورة افتراضية من الأصول المحلية لضمان التناسق
        image: 'assets/images/1.png', 
        description: _desc.text,
        category: 'Chair', // تصنيف افتراضي عند الإضافة السريعة
      ));
      _name.clear(); 
      _price.clear(); 
      _desc.clear();
      _refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xfffff3d9), // خلفية مريحة ومتناسقة مع الهوية العامة للتطبيق
        appBar: AppBar(
          backgroundColor: const Color(0xFFF5B612),
          title: const Text('Admin Panel', style: TextStyle(fontWeight: FontWeight.bold)),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout), 
              onPressed: () => Navigator.pushReplacement(
                context, 
                MaterialPageRoute(builder: (context) => const LoginPage()),
              ),
            )
          ],
          bottom: const TabBar(
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'Add Product'), 
              Tab(text: 'Orders'),
            ],
          ),
        ),
        body: TabBarView(children: [
          // الواجهة الأولى: إضافة المنتجات وعرضها
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              CustomTextField(label: 'Name', hint: 'Product Name', controller: _name),
              CustomTextField(label: 'Price', hint: '0.00', controller: _price, keyboardType: TextInputType.number),
              CustomTextField(label: 'Description', hint: 'Details', controller: _desc),
              const SizedBox(height: 12),
              CustomButton(text: 'Save Product', onPressed: _save),
              const SizedBox(height: 20),
              
              // عنوان القائمة لإعطاء مظهر منسق للوحة التحكم
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Manage Products', 
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ),
              const SizedBox(height: 8),

              ListView.builder(
                shrinkWrap: true, 
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _items.length,
                itemBuilder: (context, idx) => Card(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  child: ListTile(
                    title: Text(_items[idx].name, style: const TextStyle(fontWeight: FontWeight.w500)),
                    subtitle: Text('\$${_items[idx].price}'),
                    // دمج زري التعديل والحذف معاً في الجهة اليمنى
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // 2. زر التعديل الجديد (أيقونة القلم)
                        IconButton(
                          icon: const Icon(Icons.edit, color: Color(0xFFF5B612)), 
                          onPressed: () async {
                            // الانتقال لصفحة التعديل وانتظار النتيجة المرتجعة
                            final bool? isUpdated = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EditProductPage(product: _items[idx]),
                              ),
                            );
                            // إذا تمت عملية الحفظ بنجاح، نقوم بتحديث الشاشة فوراً
                            if (isUpdated == true) {
                              _refresh();
                            }
                          },
                        ),
                        // زر الحذف القديم
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red), 
                          onPressed: () async {
                            await DatabaseHelper.instance.deleteProduct(_items[idx].id!);
                            _refresh();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ]),
          ),
          
          // الواجهة الثانية: عرض الطلبات الحالية
          _orders.isEmpty
              ? const Center(child: Text('No orders yet', style: TextStyle(color: Colors.grey)))
              : ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: _orders.length,
                  itemBuilder: (context, idx) => Card(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xfffff3d9),
                        child: Icon(Icons.shopping_bag, color: Color(0xFFF5B612)),
                      ),
                      title: Text('Product: ${_orders[idx].productName}', style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('User ID: ${_orders[idx].userId}'),
                      trailing: Text('Qty: ${_orders[idx].quantity}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    ),
                  ),
                )
        ]),
      ),
    );
  }
}