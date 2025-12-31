import 'package:ecommerce/components/intro_button.dart';
import 'package:flutter/material.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  void _shop(BuildContext context) {
    Navigator.pushNamed(context, '/shop');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //Icon
            Icon(
              Icons.shopping_bag,
              size: 75,
              color: Theme.of(context).colorScheme.inversePrimary,
            ),

            //Title
            const SizedBox(height: 10),
            Text(
              'Minimal Shop',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),

            //Sub Title
            const SizedBox(height: 10),
            Text('Premium Quality Products', style: TextStyle(fontSize: 15)),

            //Icon Button
            const SizedBox(height: 20),
            IntroButton(
              onTap: () => _shop(context),
              child: Icon(Icons.login, ),
            ),
          ],
        ),
      ),
    );
  }
}
