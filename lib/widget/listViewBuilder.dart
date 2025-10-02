import 'package:flutter/material.dart';

class Listviewbuilder extends StatelessWidget {
  const Listviewbuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: 20,
        itemBuilder: (context, index) {
          return Container(
            height: 50,
            width: double.infinity,
            color: Colors.deepPurple,
            child: Center(
                child: Text(
              '${index + 1}',
              style: TextStyle(color: Colors.white),
            )),
          );
        },
      ),
    );
  }
}
