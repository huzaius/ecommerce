import 'package:ecommerce/models/product.dart';
import 'package:ecommerce/models/shop.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyProductTile extends StatelessWidget {
  final Product product;

  const MyProductTile({super.key, required this.product});

  void addToCart(BuildContext context) {
    //show dailogue bos to ask user to confirm to add to art
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Add to Cart"),
        content: Text("Do you want to add ${product.name} to cart?"),
        actions: [
          //cancel
          MaterialButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text("Cancel"),
          ),
          //confirm
          MaterialButton(
            onPressed: () {
              //add to cart
              Navigator.of(context).pop();
              context.read<Shop>().addToCart(product);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("${product.name} added to cart")),
              );
              Navigator.pushNamed(context, '/cart');
            },
            child: Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    //Product Display Area
    return Container(
      margin: EdgeInsets.all(25),
      padding: EdgeInsets.all(25),
      width: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).colorScheme.primary,
      ),
      //Product Display Area
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Product  Image Placeholder
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: Container(
                  margin: EdgeInsets.all(30),
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  child: Center(
                    child: Image.asset(product.imageUrl, fit: BoxFit.cover),
                  ),
                ),
              ),

              //Product Item Name Placeholder
              SizedBox(height: 10),
              Text(
                product.name,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              //Product Description Placeholder
              RichText(
                text: TextSpan(
                  text: product.description,
                  style: TextStyle(
                    fontSize: 15,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                ),
              ),
            ],
          ),

          //Price and Add to Cart Button
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //Price Area
              Center(
                child: Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              //Add to Cart Button
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Theme.of(context).colorScheme.secondary,
                ),
                child: IconButton(
                  onPressed: () => addToCart(context),
                  icon: Icon(Icons.add),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
