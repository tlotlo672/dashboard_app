import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class DashboardPage extends StatelessWidget {
  final FirestoreService firestoreService = FirestoreService();

  DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Orders Dashboard")),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: firestoreService.getOrders(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          final orders = snapshot.data!;
          if (orders.isEmpty) {
            return const Center(child: Text("No orders yet"));
          }

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text("Customer Email")),
                DataColumn(label: Text("Items Ordered")),
                DataColumn(label: Text("Status")),
                DataColumn(label: Text("Update")),
                DataColumn(label: Text("Delete")),
              ],
              rows: orders.map((order) {
                final customerEmail = order['email'] ?? 'N/A';

                // Build items string
                String itemsList = "";
                if (order['items'] != null) {
                  final items = List.from(order['items']);
                  itemsList = items.map((item) {
                    final name = item['name'] ?? 'N/A'; // <-- product name
                    final size = item['size'] ?? '';
                    final color = item['color'] ?? '';
                    final qty = item['quantity'] ?? 1;
                    return "$name (Size: $size, Color: $color) x$qty";
                  }).join("\n");
                }

                final status = order['status'] ?? 'Pending';
                final orderId = order['id'];

                return DataRow(cells: [
                  DataCell(Text(customerEmail)),
                  DataCell(Text(itemsList)),
                  DataCell(Text(status)),
                  DataCell(
                    DropdownButton<String>(
                      value: status,
                      items: ["Pending", "Processing", "Completed"]
                          .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          firestoreService.updateOrderStatus(orderId, val);
                        }
                      },
                    ),
                  ),
                  DataCell(
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        // Confirm delete
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text("Delete Order"),
                            content: const Text("Are you sure you want to delete this order?"),
                            actions: [
                              TextButton(
                                  onPressed: () => Navigator.of(ctx).pop(),
                                  child: const Text("Cancel")),
                              TextButton(
                                  onPressed: () {
                                    firestoreService.deleteOrder(orderId);
                                    Navigator.of(ctx).pop();
                                  },
                                  child: const Text("Delete", style: TextStyle(color: Colors.red))),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ]);
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}
