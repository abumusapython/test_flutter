import 'package:flutter/material.dart';

class SliverAppbars extends StatelessWidget {
  const SliverAppbars({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: <Widget>[
            SliverAppBar(
              leading: Icon(
                Icons.flutter_dash,
                color: Colors.white,
              ),
              actions: [
                Icon(
                  Icons.menu,
                  color: Colors.white,
                )
              ],
              pinned: true,
              backgroundColor: Colors.green,
              // expandedHeight: 200,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  'Flutter',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                background: Image.network(
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRUhC7vZH17ZQJCIHE06qXw53oLSJQmRawazw&s',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                childCount: 20,
                (context, index) {
                  return ListTile(
                    leading: Text('$index'),
                    title: Text('Flutter tutorial'),
                    subtitle: Text('All the gliter'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
