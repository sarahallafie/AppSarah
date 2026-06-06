
import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../database/database_helper.dart'; 

class EditProductPage extends StatefulWidget {
  final ProductModel product; // استقبال المنتج المختار لتعديله

  const EditProductPage({super.key, required this.product});

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> {
  late TextEditingController nameController;
  late TextEditingController priceController;
  late TextEditingController oldPriceController;
  late TextEditingController descriptionController;
  late TextEditingController categoryController;

  @override
  void initState() {
    super.initState();
    // تعبئة الحقول تلقائياً ببيانات المنتج الحالية ليقوم الأدمن بتعديلها بسهولة
    nameController = TextEditingController(text: widget.product.name);
    priceController = TextEditingController(text: widget.product.price.toString());
    oldPriceController = TextEditingController(text: widget.product.oldPrice.toString());
    descriptionController = TextEditingController(text: widget.product.description);
    categoryController = TextEditingController(text: widget.product.category);
  }

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    oldPriceController.dispose();
    descriptionController.dispose();
    categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffff3d9), // متناسق مع ألوان تطبيقكِ المريحة للعين
      appBar: AppBar(
        title: const Text('Edit Product', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFF5B612),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Product Name', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Price', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: oldPriceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Old Price', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Description', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: categoryController,
              decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF5B612),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () async {
                  if (nameController.text.isNotEmpty && priceController.text.isNotEmpty) {
                    // بناء كائن المنتج المعدل مع الحفاظ على نفس الـ id القديم
                    ProductModel updatedProduct = ProductModel(
                      id: widget.product.id, 
                      name: nameController.text,
                      price: double.parse(priceController.text),
                      oldPrice: double.parse(oldPriceController.text),
                      image: widget.product.image, // الحفاظ على نفس الصورة الحالية
                      description: descriptionController.text,
                      category: categoryController.text,
                    );

                    // تحديث البيانات في قاعدة البيانات
                    await DatabaseHelper.instance.updateProduct(updatedProduct);

                    // الرجوع لصفحة الأدمن وإخبارها بنجاح التعديل لتحديث القائمة
                    if (context.mounted) {
                      Navigator.pop(context, true);
                    }
                  }
                },
                child: const Text(
                  'Save Changes',
                  style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}