import 'package:flutter/material.dart';

class AspectRation extends StatelessWidget {
  const AspectRation({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: SingleChildScrollView(
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 20 / 20,
            child: Image.network(
                'https://fastly.picsum.photos/id/1074/400/400.jpg?hmac=eH9O4qH8NQGitzB3QaCq9jrbDZr7KQkaW_w17w0uoGM'),
          ),
          SizedBox(
              height: 20), // Adding spacing between the two AspectRatio widgets
          AspectRatio(
            aspectRatio: 4 / 3,
            child: Image.network(
                'https://fastly.picsum.photos/id/1074/400/400.jpg?hmac=eH9O4qH8NQGitzB3QaCq9jrbDZr7KQkaW_w17w0uoGM'),
          ),
        ],
      ),
    ));
  }
}
