import 'package:ecommerce/components/my_drawer.dart';
import 'package:ecommerce/components/product_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce/models/shop.dart';

class ShopPage extends StatelessWidget {

  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
  

    final products = context.watch<Shop>().shop;
    return Scaffold(
      //App Bar
      appBar: AppBar(
        centerTitle: true,
        title: Center(child: Text('S H O P')),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              icon: Icon(Icons.shopping_cart),
              onPressed: () {
                Navigator.pushNamed(context, '/cart');
              },
            ),
          ),
        ],
      ),

      //Drawer
      drawer: MyDrawer(),

      //Body
      body: Column(
        children: [
          //Welcome Text
          SizedBox(height: 20),
          Center(
            child: Text(
              'Pick from the selected list of premium products',
              style: TextStyle(fontSize: 16,color: Theme.of(context).colorScheme.inversePrimary),
              
            ),
          ),
          SizedBox(height: 20),
          //Product Display Area

          SizedBox(
            height: 550,
            child: Expanded(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return MyProductTile(product: products[index]);
                },
              ),
            ),
          ),
          
        ],
      ),
    );
  }
}
