import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'models.dart';

class ProductCard extends StatefulWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(
                image: NetworkImage(widget.product.image),
                fit: BoxFit.cover,
              ),
            ),
            child: Stack(
              children: [
                // THE LIKE BUTTON
                Positioned(
                  top: 10,
                  right: 10,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        widget.product.isFavorite = !widget.product.isFavorite;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        widget.product.isFavorite ? Icons.favorite : Icons.favorite_border,
                        size: 18,
                        color: widget.product.isFavorite ? Colors.red : Colors.black,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(widget.product.name, style: AppTheme.subHeadingStyle.copyWith(fontSize: 14)),
        Text("£${widget.product.price}", style: AppTheme.priceStyle.copyWith(color: AppTheme.greyText)),
      ],
    );
  }
}
