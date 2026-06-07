import 'package:flutter/material.dart';

import 'package:crud_operation_flutter/models/product.dart';
import 'package:crud_operation_flutter/services/product_service.dart';


class ProductFormScreen extends StatefulWidget {
  final Product? product;
  const ProductFormScreen({super.key, this.product});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final productNameController = TextEditingController();
  final productPriceController = TextEditingController();
  final productDiscountController = TextEditingController();
  final productService = ProductService();

  static const _cyan = Color(0xFF00BCD4);

  @override
  void initState() {
    super.initState();
    if (widget.product != null) {
      productNameController.text = "${widget.product?.title}";
      productPriceController.text = "${widget.product?.price}";
      productDiscountController.text = "${widget.product?.discount}";
    }
  }

  void _onSaveProduct() {
    if (productNameController.text.isEmpty ||
        productPriceController.text.isEmpty ||
        productDiscountController.text.isEmpty) return;

    final name = productNameController.text.trim();
    final price = double.parse(productPriceController.text.trim());
    final discount = double.parse(productDiscountController.text.trim());

    if (widget.product == null) {
      productService.createProduct(
        Product(id: 0, title: name, price: price, discount: discount),
      );
    } else {
      productService.updateProduct(
        Product(id: widget.product?.id, title: name, price: price, discount: discount),
      );
    }
    Navigator.pop(context, true);
  }

  InputDecoration _inputDecoration(String label, String hint, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: _cyan, fontSize: 13, letterSpacing: 0.4),
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
      prefixIcon: Icon(icon, color: _cyan.withOpacity(0.8), size: 20),
      filled: true,
      fillColor: const Color(0xFFF5FEFF),
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: _cyan.withOpacity(0.3), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: _cyan, width: 1.8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.product?.id != null;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        iconTheme: const IconThemeData(color: _cyan),
        title: Text(
          isEditing ? "Update Product" : "New Product",
          style: const TextStyle(
            color: Color(0xFF1A1A2E),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: _cyan.withOpacity(0.15)),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              isEditing
                  ? "Edit the product details below"
                  : "Fill in the details to add a new product",
              style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
            ),
            const SizedBox(height: 28),
            TextFormField(
              controller: productNameController,
              style: const TextStyle(color: Color(0xFF1A1A2E), fontSize: 15),
              decoration: _inputDecoration(
                  "Product Name", "e.g. Pepsi", Icons.shopping_bag_outlined),
            ),
            const SizedBox(height: 18),
            TextFormField(
              controller: productPriceController,
              keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
              style: const TextStyle(color: Color(0xFF1A1A2E), fontSize: 15),
              decoration: _inputDecoration(
                  "Price (\$)", "e.g. 1.99", Icons.attach_money),
            ),
            const SizedBox(height: 18),
            TextFormField(
              controller: productDiscountController,
              keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
              style: const TextStyle(color: Color(0xFF1A1A2E), fontSize: 15),
              decoration: _inputDecoration(
                  "Discount (%)", "e.g. 20", Icons.local_offer_outlined),
            ),
            const SizedBox(height: 36),
            SizedBox(
              width: double.infinity,
              child: GestureDetector(
                onTap: _onSaveProduct,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00BCD4), Color(0xFF00E5FF)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: _cyan.withOpacity(0.3),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isEditing
                            ? Icons.check_circle_outline
                            : Icons.add_circle_outline,
                        color: Colors.white,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        isEditing ? "Update Product" : "Create Product",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}