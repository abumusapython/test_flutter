import 'package:flutter/material.dart';

class ElevatedButtons extends StatelessWidget {
  const ElevatedButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(),
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  textStyle: TextStyle(fontSize: 20),
                  shadowColor: Colors.red,
                  elevation: 10,
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
                  side: BorderSide(
                    color: Colors.green,
                    width: 4,
                  )),
              onPressed: () {},
              child: Text('Click me'),
            ),
            SizedBox(
              height: 20,
            ),
            ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                // shape: RoundedRectangleBorder(),
                backgroundColor: Colors.pink,
                foregroundColor: Colors.white,
                elevation: 12,
                shadowColor: Colors.blue,
                textStyle: TextStyle(fontSize: 20),
                padding: EdgeInsets.all(20),
                side: BorderSide(
                  width: 4,
                  color: Colors.green,
                ),
              ),
              icon: Icon(
                Icons.add,
                size: 25,
              ),
              label: Text('Add'),
            ),
          ],
        ),
      ),
    );
  }
}
