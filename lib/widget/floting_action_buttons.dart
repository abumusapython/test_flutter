import 'package:flutter/material.dart';

class FlotingActionButtons extends StatelessWidget {
  const FlotingActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const SafeArea(
        child: Text('hello'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: const Text(
          'Add',
          style: TextStyle(color: Colors.white),
        ),
        icon: const Icon(
          Icons.add,
          color: Colors.white,
        ),
        hoverColor: Colors.pink,
        elevation: 10,
        hoverElevation: 20,
        backgroundColor: Colors.green,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
        ),
        // child: Icon(
        //   Icons.add,
        //   color: Colors.white,
        // ),
        onPressed: () {},
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
