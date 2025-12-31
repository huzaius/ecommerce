import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  // final bool get selectedItem = false;
//  dynamic  _selectedItem(bool selectedItem){
//   // Handle item selection logic here
//   if (selectedItem == true) {
//     selectedItem=true;
//     print('Item is selected');
//     return selectedItem;
//   } else {
//     print('Item is not selected');
//     selectedItem=false;
//     return selectedItem;
//   }

// };
  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: Column(
        children: [
          DrawerHeader(
            child: Center(
              child: Icon(
            Icons.storefront,
            size: 72,
            color: Theme.of(context).colorScheme.inversePrimary,
          ),
            ),
          ),
          Expanded(
            
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.home),
                    title: Text('S H O P'),

                    selectedColor: Colors.amber,
              
                    onTap: () {
                      Navigator.pushNamed(context, '/shop');
                      
                    },
                  ),
                  
                  
                  ListTile(
                    leading: Icon(Icons.production_quantity_limits),
                    title: Text('S H O P P I N G  C A R T',style: TextStyle(fontSize: 16),),

                    onTap: () {
                      Navigator.pushNamed(context, '/cart');
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.settings),
                    title: Text('S E T T I N G S'),
                    onTap: () {
                      Navigator.pushNamed(context, '/settings');
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.info),
                    title: Text('A B O U T'),
                    onTap: () {
                      Navigator.pushNamed(context, '/about');
                    },
                  ),
                  
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20.0),
            child: ListTile(
              leading: Icon(Icons.logout),
              title: Text('S I G N  O U T'),
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(context, '/intro', (route) => false);
              },
            ),
          ),
        ],
      ),
    );
  }
}
