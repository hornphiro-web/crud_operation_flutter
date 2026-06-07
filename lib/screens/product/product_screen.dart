import 'package:flutter/material.dart';

import 'package:crud_operation_flutter/models/product.dart';
import 'package:crud_operation_flutter/services/product_service.dart';
import 'package:crud_operation_flutter/widgets/product_card_widget.dart';
import 'package:crud_operation_flutter/screens/product/product_form_screen.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List<Product> productList = [];
  final ProductService productService = ProductService();

  static const _cyan = Color(0xFF00BCD4);

  @override
  void initState() {
    super.initState();
    _getAllProduct();
  }

  void _getAllProduct() {
    var list = productService.getAllProduct();
    if (list.isEmpty) {
      productService.createProduct(
          Product(id: 1, title: "Pepsi", price: 1.5, discount: 50));
      productService.createProduct(
          Product(id: 2, title: "Coca-Cola", price: 2, discount: 50));
    }
    setState(() {
      productList = productService.getAllProduct();
    });
  }

  void _navigateToForm({Product? product}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductFormScreen(product: product),
      ),
    ).then((_) => _getAllProduct());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        title: Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: _cyan,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              "Products",
              style: TextStyle(
                color: Color(0xFF1A1A2E),
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: _cyan.withOpacity(0.2)),
        ),
        actions: [
          GestureDetector(
            onTap: () => _navigateToForm(),
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: _cyan.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _cyan.withOpacity(0.5), width: 1),
              ),
              child: const Row(
                children: [
                  Icon(Icons.add, color: _cyan, size: 18),
                  SizedBox(width: 4),
                  Text(
                    "Add",
                    style: TextStyle(
                      color: _cyan,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: productList.isEmpty ? _emptyState() : _productListView(),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inventory_2_outlined,
              size: 64, color: _cyan.withOpacity(0.3)),
          const SizedBox(height: 16),
          Text(
            "No products yet",
            style: TextStyle(color: Colors.grey.shade400, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _productListView() {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 16, bottom: 30),
      itemCount: productList.length,
      itemBuilder: (context, index) {
        final product = productList[index];
        return GestureDetector(
          onTap: () => _navigateToForm(product: product),
          child: ProductCardWidget(
            leading: "${product.id}",
            title: "${product.title}",
            subtitle:
            "Price: \$${product.price}   •   Discount: ${product.discount}%",
            onClickDelete: () {
              productService.deleteProduct(product.id ?? 0);
              _getAllProduct();
            },
          ),
        );
      },
    );
  }
}