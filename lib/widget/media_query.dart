import 'package:flutter/material.dart';

class MediaQuerys extends StatelessWidget {
  const MediaQuerys({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        height: height * 0.4,
        width: width * 0.5,
        color: Colors.green,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Height $height',
              style: TextStyle(fontSize: width * 0.03),
            ),
            Text(
              'width $width',
              style: TextStyle(fontSize: width * 0.03),
            ),
          ],
        ),
      ),
    );
  }
}
