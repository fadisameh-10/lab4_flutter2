import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'models.dart';

class CartItemWidget extends StatelessWidget {
  final CartItem item;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  const CartItemWidget({
    super.key,
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              item.product.image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.product.name, style: AppTheme.subHeadingStyle),
                const SizedBox(height: 5),
                Text("£${item.product.price}", style: AppTheme.priceStyle),
                const SizedBox(height: 10),
                Row(
                  children: [
                    GestureDetector(onTap: onDecrement, child: _buildCounterBtn(Icons.remove)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text("${item.quantity}", style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    GestureDetector(onTap: onIncrement, child: _buildCounterBtn(Icons.add)),
                  ],
                )
              ],
            ),
          ),
          Column(
            children: [
              Text(item.product.size, style: TextStyle(color: Colors.grey[400], fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              IconButton(
                icon: Icon(Icons.delete_outline, color: Colors.grey[400]),
                onPressed: onRemove,
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildCounterBtn(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 14, color: Colors.grey),
    );
  }
}