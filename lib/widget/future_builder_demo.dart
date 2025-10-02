import 'package:flutter/material.dart';

class FutureBuilderDemo extends StatelessWidget {
  const FutureBuilderDemo({super.key});

  Future<String> getData() {
    return Future.delayed(
      Duration(seconds: 3),
      () {
        throw 'Error occured';
        // return "Data loaded";
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FutureBuilder(
          future: getData(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else if (snapshot.hasData) {
              return Text(snapshot.data.toString());
            } else {
              return Text(snapshot.error.toString());
            }
          },
        ),
      ),
    );
  }
}
