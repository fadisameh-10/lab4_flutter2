import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'cart_item_widget.dart';
import 'models.dart';

class CartScreen extends StatefulWidget {
  final Product? addedProduct;

  const CartScreen({super.key, this.addedProduct});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {

  @override
  void initState() {
    super.initState();

    if (widget.addedProduct != null) {
      bool alreadyExists = globalCartItems.any((item) => item.product.id == widget.addedProduct!.id);

      if (!alreadyExists) {
        setState(() {
          globalCartItems.add(CartItem(product: widget.addedProduct!, quantity: 1));
        });
      }
    }
  }

  double get subTotal => globalCartItems.fold(0, (sum, item) => sum + (item.product.price * item.quantity));
  double get shippingCost => globalCartItems.isEmpty ? 0.0 : 12.50;
  double get grandTotal => subTotal + shippingCost;

  void increaseQty(int index) {
    setState(() {
      globalCartItems[index].quantity++;
    });
  }

  void decreaseQty(int index) {
    setState(() {
      if (globalCartItems[index].quantity > 1) {
        globalCartItems[index].quantity--;
      } else {
        // If it goes to 0, remove it
        globalCartItems.removeAt(index);
      }
    });
  }

  void removeItem(int index) {
    setState(() {
      globalCartItems.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          children: [
            Text("My Cart", style: AppTheme.subHeadingStyle),
            Text("${globalCartItems.length} items", style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        centerTitle: true,
      ),
      body: globalCartItems.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.shopping_cart_outlined, size: 60, color: Colors.grey),
            const SizedBox(height: 10),
            const Text("Your cart is empty"),
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Go Shopping", style: TextStyle(fontSize: 18))
            )
          ],
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: globalCartItems.length,
              separatorBuilder: (ctx, i) => const Divider(),
              itemBuilder: (context, index) {
                return CartItemWidget(
                  item: globalCartItems[index],
                  onIncrement: () => increaseQty(index),
                  onDecrement: () => decreaseQty(index),
                  onRemove: () => removeItem(index),
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.all(25),
            decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, -5))]
            ),
            child: Column(
              children: [
                _buildSummaryRow("Sub total :", "£${subTotal.toStringAsFixed(2)}"),
                const SizedBox(height: 10),
                _buildSummaryRow("Shipping :", "£${shippingCost.toStringAsFixed(2)}"),
                const SizedBox(height: 10),
                const Divider(),
                const SizedBox(height: 10),
                _buildSummaryRow("Bag Total :", "£${grandTotal.toStringAsFixed(2)}", isTotal: true),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.accentColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      elevation: 0,
                    ),
                    child: const Text("Checkout", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(
            color: Colors.grey,
            fontSize: 16,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal
        )),
        Text(value, style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: isTotal ? AppTheme.accentColor : Colors.purple
        )),
      ],
    );
  }
}