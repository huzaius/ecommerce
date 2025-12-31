
import 'package:ecommerce/models/product.dart';
import 'package:flutter/material.dart';

class Shop extends ChangeNotifier {
  

  //product list
  final List<Product> _shop = [
    Product(
      name: 'Leather Jacket',
      description: 'Premium quality leather jacket This jackaet offers both style and durability.',
      price: 120.0,
      imageUrl: 'assets/images/leather_jacket.webp',
    ),
    Product(
      name: 'Running Shoes',
      description: 'Comfortable running shoes for daily use',
      price: 80.0,
      imageUrl: 'assets/images/running_shoes.png',  
    ),
    Product(
      name: 'Smart Watch',
      description: 'Feature-rich smart watch with health tracking',
      price: 150.0,
      imageUrl: 'assets/images/smartwatches.jpg',
    ),
    Product(
      name: 'Wireless Earbuds',
      description: 'High-quality wireless earbuds with noise cancellation',
      price: 60.0,
      imageUrl: 'assets/images/earbuds.jpg',
    ),
    Product(
      name: 'Sunglasses',
      description: 'Stylish sunglasses with UV protection',
      price: 40.0,
      imageUrl: 'assets/images/sunglasses.jpg',
    ),
    Product(
      name: 'Backpack',
      description: 'Durable backpack for everyday use',
      price: 70.0,
      imageUrl: 'assets/images/bag.jpg',
    ),
    Product(
      name: 'Denim Jeans',
      description: 'Classic fit denim jeans',
      price: 90.0,
      imageUrl: 'assets/images/jeans.jpg',
    ),
    Product(
      name: 'Casual T-Shirt',
      description: 'Comfortable casual t-shirt',
      price: 30.0,
      imageUrl: 'assets/images/t-shirt.jpg',
    ),

  ];

  //user cart list
  final List<Product> _cart = [];

  //get product list
  List<Product> get shop => _shop;

  //get user cart list
  List<Product> get cart => _cart;  
  //add to cart
  void addToCart(Product item){
    _cart.add(item);
    notifyListeners();
  }
  //remove from cart
  void removeFromCart(Product item){
    _cart.remove(item);
    notifyListeners();
  }

  //calculate cart total
  double get cartTotal {
    double total = 0.0;
    for (var item in _cart) {
      total += item.price;
    }
    return total;
  }
}