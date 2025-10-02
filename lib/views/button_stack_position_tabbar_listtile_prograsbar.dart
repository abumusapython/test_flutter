import 'package:flutter/material.dart';

class BtnStkPsnTbr extends StatefulWidget {
  const BtnStkPsnTbr({super.key});

  @override
  State<BtnStkPsnTbr> createState() => _BtnStkPsnTbrState();
}

class _BtnStkPsnTbrState extends State<BtnStkPsnTbr> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LinearProgressIndicator(
              backgroundColor: Colors.green,
              color: Colors.red,
              minHeight: 10,
            ),
            CircularProgressIndicator(
              backgroundColor: Colors.green,
              color: Colors.red,
              strokeWidth: 10,
              // value: 0.5,
            ),
            // ExpansionTile(
            //   title: Text('Are you ready ?'),
            //   subtitle: Text('for app development'),
            //   leading: Icon(Icons.message),
            //   // trailing: Icon(Icons.margin),
            //   children: [
            //     Text("One"),
            //     Text("Two"),
            //     Text("Three"),
            //   ],
            // ),
            // ListTile(
            //   leading: CircleAvatar(
            //     backgroundColor: Colors.green,
            //     radius: 30,
            //   ),
            //   title: Text('MD. ABU MUSA'),
            //   subtitle: Text('Hello there'),
            //   trailing: Column(
            //     children: [
            //       Icon(Icons.check),
            //       Text('Time'),
            //     ],
            //   ),
            // ),
            // Container(
            //   height: 120,
            //   child: Stack(
            //     // alignment: Alignment.center,
            //     children: [
            //       Container(
            //         height: 100,
            //         width: 200,
            //         color: Colors.green,
            //       ),
            //       Positioned(
            //         bottom: 2,
            //         left: 5,
            //         child: Container(
            //           decoration: BoxDecoration(
            //             shape: BoxShape.circle,
            //             color: Colors.red,
            //           ),
            //           height: 60,
            //           width: 100,
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            SizedBox(
              height: 10,
            ),
            IconButton(
              iconSize: 50,
              style: IconButton.styleFrom(
                padding: EdgeInsets.all(10),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              color: Colors.blue,
              onPressed: () {},
              icon: Icon(Icons.search),
            ),
            SizedBox(
              height: 30,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  textStyle: TextStyle(
                    fontSize: 20,
                  ),
                  padding: EdgeInsets.all(20)),
              onPressed: () {},
              child: Text('This is Elevated Button'),
            ),
            SizedBox(
              height: 20,
            ),
            Container(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
              ),
              width: double.infinity,
              height: 100,
              child: TextButton(
                style: TextButton.styleFrom(
                  disabledBackgroundColor: Colors.red,
                  disabledForegroundColor: Colors.black,
                  elevation: 100,
                  shadowColor: Colors.red,
                  backgroundColor: Colors.green,
                  padding: EdgeInsets.all(30),
                  foregroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                  side: BorderSide(
                    color: Colors.blue,
                    width: 6,
                    strokeAlign: 2,
                  ),
                ),

                // onLongPress: () {
                //   print("On Long Press");
                // },
                onPressed: null,
                child: Text(
                  'Log in',
                  style: TextStyle(
                    // color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
