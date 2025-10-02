import 'package:flutter/material.dart';

class PopUpMenueDemo extends StatelessWidget {
  const PopUpMenueDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pop Up Menue Button'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: [
          PopupMenuButton(
            icon: Icon(Icons.menu),
            onSelected: (value) {
              // print("You have selected $value");
            },
            offset: Offset(0, 40),
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  child: Text('Home'),
                  value: 'home',
                ),
                PopupMenuItem(
                  child: Text('About'),
                  value: 'about',
                ),
                PopupMenuItem(
                  child: Text('Contact Us'),
                  value: 'contact_us',
                ),
              ];
            },
          ),
        ],
      ),
    );
  }
}
