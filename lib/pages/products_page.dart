import 'package:flutter/material.dart';


class MyDrawerPage extends StatefulWidget {
  const MyDrawerPage({super.key});

  @override
  State<MyDrawerPage> createState() => _MyDrawerPageState();
}

class _MyDrawerPageState extends State<MyDrawerPage> {
  int _selectedIndex = 0; // State variable to track the selected index

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // You can also add navigation logic here
    // Navigator.pop(context); // Close the drawer
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Navigation Drawer'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero, // Important: Remove default ListView padding
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text('Menu Header'),
            ),
            ListTile(
              title: const Text('Home'),
              leading: const Icon(Icons.home),
              selected: _selectedIndex == 0, // Set selected state
              selectedTileColor: Colors.blue.shade100, // Background color when selected
              selectedColor: Colors.blue, // Text/icon color when selected
              onTap: () {
                _onItemTapped(0);
              },
            ),
            ListTile(
              title: const Text('Settings'),
              leading: const Icon(Icons.settings),
              selected: _selectedIndex == 1,
              selectedTileColor: Colors.blue.shade100,
              selectedColor: Colors.blue,
              onTap: () {
                _onItemTapped(1);
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Text('Selected index: $_selectedIndex'),
      ),
    );
  }
}
