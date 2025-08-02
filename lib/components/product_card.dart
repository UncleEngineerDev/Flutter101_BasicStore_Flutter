import 'package:flutter/material.dart';
import '../../models/products.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Center(
              child: Image.network(
                height: 200,
                product.image
              ),
            ),
            SizedBox(height: 15),
            // Title
            Text(
              product.title,
              style: TextStyle(
                color: Colors.blue,
                fontSize: 15,
                fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(height: 8),
            // Descriptions
            Text(
              product.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
              ),
            ),
            SizedBox(height: 8),
            // Price
            Text(
              '\$ ${product.price}',
              textAlign: TextAlign.left,
              style: TextStyle(
                color: Colors.green,
                fontSize: 20,
                fontWeight: FontWeight.bold
              ),
            )
          ],
          
        )
      ),
    );
  }
}
