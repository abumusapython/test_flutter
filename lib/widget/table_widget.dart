import 'package:flutter/material.dart';

class TableWidget extends StatelessWidget {
  const TableWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: DataTable(
          columns: const [
            DataColumn(
              label: Text('ID'),
            ),
            DataColumn(label: Text('Name')),
            DataColumn(label: Text('Class')),
          ],
          rows: [
            DataRow(
              cells: [
                DataCell(
                  Text('1'),
                ),
                DataCell(
                  Text('Abu Musa'),
                ),
                DataCell(Text('1'))
              ],
            ),
            DataRow(cells: [
              DataCell(Text('2')),
              DataCell(Text('Abu Esha')),
              DataCell(Text('2')),
            ])
          ],
        ),
      ),
    );
  }
}
