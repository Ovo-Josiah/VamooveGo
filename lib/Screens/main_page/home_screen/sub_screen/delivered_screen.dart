// import 'package:flutter/material.dart';
// import 'package:vamoovego/model/dummydata.dart';
// import 'package:vamoovego/shared/order_container.dart';

// class DeliveredScreen extends StatefulWidget {
//   const DeliveredScreen({super.key});

//   @override
//   State<DeliveredScreen> createState() => _DeliveredScreenState();
// }

// class _DeliveredScreenState extends State<DeliveredScreen> {
//   final orders = data.where((order) => order['status'] == 'Pending').toList();
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.grey[200], // Light grey background instead of white
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//         child: ListView.builder(
//             itemCount: orders.length,
//             shrinkWrap: true,
//             physics: AlwaysScrollableScrollPhysics(),
//             itemBuilder: (context, index) {
//               final order = orders[index];
//               return OrderContainer(
//                 // price: order['price'],
//                 orderId: order['orderId'],
//                 quantity: order['quantity'],
//                 status: order['status'],
//                 time: order['date'],
//                 trackingNumber: order['paymentRef'],
//               );
//             }),
//       ),
//     );
//   }
// }
