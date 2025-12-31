
import 'package:ecommerce/components/my_drawer.dart';
import 'package:ecommerce/theme/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Center(child: Text('S E T T I N G S')),actions: [
        IconButton(
          icon: Icon(Icons.shopping_cart),
          onPressed: () {
            Navigator.pushNamed(context, '/cart');
          },
        ),
      ],),
      drawer: MyDrawer(),
      body: Container(
        margin: EdgeInsets.all(16.0),
        padding: EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.0),
          color: Theme.of(context).colorScheme.surface,
        ),
        child: Row(
          children: [
            Text('Theme', style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),),
            Spacer(),
            Switch(
              value: Provider.of<ThemeProvider>(context).isDarkMode, 
              onChanged: (value) => Provider.of<ThemeProvider>(context, listen: false).toggleTheme(value),
            ),
          ],
        ),
      ),
    );
  }
}