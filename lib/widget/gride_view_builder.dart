import 'package:flutter/material.dart';

class GrideViewBuilder extends StatelessWidget {
  const GrideViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        padding: EdgeInsets.all(8),
        itemCount: 10,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 2 / 1,
        ),
        itemBuilder: (context, index) {
          return Image.network(
            'https://cdn.pixabay.com/photo/2017/04/13/10/35/kabba-2227164_1280.jpg',
            fit: BoxFit.cover,
          );
        },
      ),
    );
  }
}
