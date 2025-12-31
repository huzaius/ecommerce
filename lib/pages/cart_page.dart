import 'package:ecommerce/components/my_drawer.dart';
import 'package:ecommerce/models/shop.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
      //cart items
  final cart = context.watch<Shop>().cart;
  
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Center(child: Text('C A R T')),
      actions: [
        IconButton(
          icon: Icon(Icons.shopping_cart),
          onPressed: () {
            Navigator.pushNamed(context, '/cart');
          },
        ),
      ],),

      //Drawer
      drawer: MyDrawer(),

      //Body
      body: Column(
        children: [
          
          Expanded(
            child: ListView.builder(itemBuilder: (context, index) {
          return ListTile(
            leading: Image.asset( cart[index].imageUrl, width: 50, height: 50, fit: BoxFit.cover,),
            title: Text(cart[index].name,style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: Text(cart[index].description, maxLines: 1, overflow: TextOverflow.ellipsis,),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('\$${cart[index].price.toStringAsFixed(2)}'),
                IconButton(
                  icon: const Icon(Icons.delete),
                  color: Theme.of(context).colorScheme.error,
                  onPressed: () => context.read<Shop>().removeFromCart(cart[index]),
                ),
              ],
            ),
          );
          
            }, itemCount: cart.length,),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total:',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  '\$${context.watch<Shop>().cartTotal.toStringAsFixed(2)}',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          
          ],


      ),
        //Payment Button
        floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            // Implement payment functionality here
          },
          label: const Text('Proceed to Payment'),
          icon: const Icon(Icons.payment),
        ),
       
        
      );
  }
}