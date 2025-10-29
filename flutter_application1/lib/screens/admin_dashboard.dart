import 'package:flutter/material.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  List<Map<String, dynamic>> orders = [
    {'id': 'order_1', 'user': 'User A', 'status': 'preparing'},
    {'id': 'order_2', 'user': 'User B', 'status': 'on the way'},
  ];

  void _changeStatus(int idx, String status) {
    setState(() => orders[idx]['status'] = status);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Order ${orders[idx]['id']} -> $status')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (ctx, i) {
          final o = orders[i];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(o['id']),
              subtitle: Text('User: ${o['user']}'),
              trailing: DropdownButton<String>(
                value: o['status'],
                items: const [
                  DropdownMenuItem(
                    value: 'preparing',
                    child: Text('Preparing'),
                  ),
                  DropdownMenuItem(
                    value: 'on the way',
                    child: Text('On the way'),
                  ),
                  DropdownMenuItem(
                    value: 'delivered',
                    child: Text('Delivered'),
                  ),
                ],
                onChanged: (val) {
                  if (val != null) _changeStatus(i, val);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
