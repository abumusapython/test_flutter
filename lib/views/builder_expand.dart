import 'package:flutter/material.dart';

class BuilderExpand extends StatelessWidget {
  BuilderExpand({super.key});

  final List<Map> nameList = [
    {
      'name': 'Parven Sultana',
      'age': '35',
      'is_veryfide': true,
    },
    {
      'name': 'Ruma Sultana',
      'age': '30',
      'is_veryfide': true,
    },
    {
      'name': 'Abu Musa',
      'age': '28',
      'pp': 'M',
      'is_veryfide': true,
    },
    {
      'name': 'Abu Esha',
      'age': '25',
      'pp': 'E',
      'is_veryfide': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: IndexedStack(
              index: 1,
              children: [
                Container(
                  color: Colors.green,
                ),
                Container(
                  color: Colors.red,
                ),
              ],
            ),
          ),
          // Expanded(
          //   child: OrientationBuilder(
          //     builder: (context, orientation) {
          //       return Container(
          //         color: orientation == Orientation.portrait
          //             ? Colors.red
          //             : Colors.blue,
          //       );
          //     },
          //   ),
          // ),
          // LayoutBuilder(
          //   builder: (context, constraints) {
          //     if (constraints.maxWidth <= 600) {
          //       return Text('Mobile User');
          //     } else if (constraints.maxWidth <= 900 &&
          //         constraints.maxWidth > 600) {
          //       return Text('Tablet');
          //     } else {
          //       return Text('Computer / Web');
          //     }
          //   },
          // ),
          // Expanded(
          //   child: GridView.builder(
          //     itemCount: nameList.length,
          //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          //       crossAxisSpacing: 10,
          //       mainAxisSpacing: 10,
          //       crossAxisCount: nameList.length,
          //     ),
          //     itemBuilder: (context, index) {
          //       return Container(
          //         color: Colors.green,
          //         child: Text('${index + 1}'),
          //       );
          //     },
          //   ),
          // ),
          // Expanded(
          //   child: ListView.builder(
          //     itemCount: nameList.length,
          //     itemBuilder: (context, index) {
          //       return ListTile(
          //         leading: CircleAvatar(
          //           maxRadius: 60,
          //           child: Text(nameList[index]['pp'] ?? 'Empty'),
          //           backgroundColor: Colors.green,
          //         ),
          //         title: Text(nameList[index]['name']),
          //         subtitle: Text('Age is ' + nameList[index]['age']),
          //         trailing: nameList[index]['is_veryfide']
          //             ? const Icon(
          //                 Icons.check_circle,
          //                 color: Colors.green,
          //               )
          //             : Icon(Icons.close),
          //       );
          //     },
          //   ),
          // )
        ],
      ),
    );
  }
}
