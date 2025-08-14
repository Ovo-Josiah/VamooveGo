import 'package:flutter/material.dart';
import 'package:vamoovego/shared/order_container.dart';
import 'package:vamoovego/model/dummydata.dart';

class AllOrders extends StatefulWidget {
  const AllOrders({super.key});

  @override
  State<AllOrders> createState() => _AllOrdersState();
}

class _AllOrdersState extends State<AllOrders> {
  final load = data;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[200], // Light grey background instead of white
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: ListView.builder(
          itemCount: 5,
          shrinkWrap: true,
          physics: AlwaysScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            // final order = load[index];
            //     p
            return OrderContainer();
            // return OrderContainer(
            //   orderId: order['orderId'],
            //   price: order['price'],
            //   quantity: order['itemQty'],
            //   time: order['dateTime'],
            //   trackingNumber: order['paymentRef'],
            // );
          },
        ),
      ),
    );
  }
}
