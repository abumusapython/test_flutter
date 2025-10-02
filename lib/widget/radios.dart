import 'package:flutter/material.dart';

class Radios extends StatefulWidget {
  const Radios({super.key});

  @override
  State<Radios> createState() => _RadiosState();
}

enum Lang { Flutter, Java, Kotlin }

class _RadiosState extends State<Radios> {
  Lang? _selectedItem = Lang.Flutter;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ListTile(
              title: Text('Flutter'),
              leading: Radio(
                value: Lang.Flutter,
                groupValue: _selectedItem,
                onChanged: (Lang? value) {
                  setState(() {});
                  _selectedItem = value;
                },
              ),
            ),
            ListTile(
              title: Text('Java'),
              leading: Radio(
                value: Lang.Java,
                groupValue: _selectedItem,
                onChanged: (Lang? value) {
                  setState(() {});
                  _selectedItem = value;
                },
              ),
            ),
            ListTile(
              title: Text('Kotline'),
              leading: Radio(
                value: Lang.Kotlin,
                groupValue: _selectedItem,
                onChanged: (Lang? value) {
                  setState(() {});
                  _selectedItem = value;
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
