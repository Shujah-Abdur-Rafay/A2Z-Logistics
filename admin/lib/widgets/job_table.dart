import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class JobTable extends StatelessWidget {
  final bool showActions;

  const JobTable({super.key, this.showActions = false});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: [
          const DataColumn(label: Text('Job ID')),
          const DataColumn(label: Text('Driver')),
          const DataColumn(label: Text('Client')),
          const DataColumn(label: Text('Status')),
          const DataColumn(label: Text('Pickup')),
          const DataColumn(label: Text('Dropoff')),
          const DataColumn(label: Text('Profit')),
          if (showActions) const DataColumn(label: Text('Actions')),
        ],
        rows: List.generate(10, (index) {
          final statuses = ['Pending', 'En Route', 'Completed'];
          final status = statuses[index % 3];
          final statusColor = status == 'Pending'
              ? Colors.orange
              : status == 'En Route'
                  ? Colors.blue
                  : Colors.green;

          return DataRow(
            cells: [
              DataCell(Text('JOB-${1000 + index}')),
              DataCell(Text('Driver ${index % 5 + 1}')),
              DataCell(Text('Client ${index % 3 + 1}')),
              DataCell(
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: statusColor),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              DataCell(Text('Address ${index + 1}A')),
              DataCell(Text('Address ${index + 1}B')),
              DataCell(Text('\$${50 + index * 5}')),
              if (showActions)
                DataCell(
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.edit, size: 16),
                        tooltip: 'Edit',
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.delete, size: 16, color: Colors.red),
                        tooltip: 'Delete',
                      ),
                    ],
                  ),
                ),
            ],
          );
        }),
      ),
    );
  }
}