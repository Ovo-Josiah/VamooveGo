import 'package:flutter/material.dart';

class OrderContainer extends StatelessWidget {
  const OrderContainer({
    super.key,
    // required this.orderId,
    // required this.time,
    // required this.trackingNumber,
    // required this.quantity,
    // required this.price
  });

  // final String orderId;
  // final DateTime time;
  // final int trackingNumber;
  // final int quantity;
  // final double price;
//  OrderDetail model;

  @override
  Widget build(BuildContext context) {
    // final height = MediaQuery.of(context).size.height;
    // final width = MediaQuery.of(context).size.width;
    void showDetail() {
      showModalBottomSheet(
          context: context,
          builder: (ctx) {
            return orderBottomDetails(ctx);
          });
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      margin: EdgeInsets.symmetric(vertical: 10),
      width: 343,
      decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(colors: [
            Colors.white,
            Colors.white,
            // const Color.fromARGB(255, 124, 27, 27)
            // const Color.fromARGB(255, 124, 27, 27)
          ], begin: Alignment.topLeft, end: Alignment.bottomRight)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                'OrderID : 505',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacer(),
              Text(
                // DateFormat('yyyy-MM-dd HH:mm').format(time.toUtc()),
                "05-08-2025",
                style: TextStyle(
                  color: Color.fromRGBO(155, 155, 155, 1),
                  fontSize: 15.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 15,
          ),
          Row(
            children: [
              Text(
                'Tracking number: ',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color.fromRGBO(155, 155, 155, 1)),
              ),
              SizedBox(
                width: 10,
              ),
              Text(
                'PAY-987654321',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              )
            ],
          ),
          SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    'Quantity: ',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color.fromRGBO(155, 155, 155, 1)),
                  ),
                  SizedBox(width: 5),
                  Text(
                    '2',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    'Total Amount:',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color.fromRGBO(155, 155, 155, 1)),
                  ),
                  SizedBox(width: 5),
                  Text(
                    '23,000',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              OutlinedButton(
                  child: Text('Details'),
                  onPressed: () {
                    showDetail();
                  }),
              Row(
                children: [
                  Text(
                    'Status: ',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color.fromRGBO(155, 155, 155, 1)),
                  ),
                  Text(
                    'Delivered',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.green),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Widget orderBottomDetails(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Order Details',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        SizedBox(
          height: 10,
        ),
        Divider(
          color: Colors.grey[300],
          thickness: 2,
        ),
        Row(
          children: [
            Text(
              'OrderId:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              '50',
              style: TextStyle(fontSize: 15),
            )
          ],
        ),
        SizedBox(
          height: 5,
        ),
        Row(
          children: [
            Text(
              'Date:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              '05/08/2025, 04:50:08',
              style: TextStyle(fontSize: 15),
            )
          ],
        ),
        SizedBox(
          height: 15,
        ),
        Divider(
          color: Colors.grey[300],
          thickness: 2,
        ),
        SizedBox(
          height: 10,
        ),
        // Customer information
        Text(
          'Customer Info',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        SizedBox(
          height: 5,
        ),
        Row(
          children: [
            Text(
              'Name:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              'Elizabeth Rotimi',
              style: TextStyle(fontSize: 15),
            )
          ],
        ),
        SizedBox(
          height: 5,
        ),
        Row(
          children: [
            Text(
              'Phone:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              '09139367676',
              style: TextStyle(fontSize: 15),
            )
          ],
        ),
        SizedBox(
          height: 5,
        ),
        Row(
          children: [
            Text(
              'Address:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              'N0 4, Mokola Foko, Ibadan.',
              style: TextStyle(fontSize: 15),
            )
          ],
        ),
        SizedBox(
          height: 10,
        ),
        Divider(
          color: Colors.grey[300],
          thickness: 2,
        ),
        SizedBox(
          height: 10,
        ),
        // Vendor
        Text(
          'Items',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        SizedBox(
          height: 5,
        ),
        Row(
          children: [
            Text(
              'Solo(Single sause X 1) - ',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              '3500',
              style: TextStyle(fontSize: 15),
            )
          ],
        ),
        SizedBox(
          height: 5,
        ),
        Row(
          children: [
            Text(
              'Delivery Fee:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              '#600',
              style: TextStyle(fontSize: 15),
            )
          ],
        ),
        Row(
          children: [
            Text(
              'Total:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              '#3,800',
              style: TextStyle(fontSize: 15),
            )
          ],
        ),
        Row(
          children: [
            Text(
              'Status:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              'Delivered',
              style: TextStyle(fontSize: 15),
            )
          ],
        ),
        Row(
          children: [
            Text(
              'Payment Ref:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              'N/A',
              style: TextStyle(fontSize: 15),
            )
          ],
        ),
        SizedBox(
          height: 5,
        ),
        Divider(
          color: Colors.grey[300],
          thickness: 2,
        ),
        SizedBox(
          height: 5,
        ),
      ],
    ),
  );
}

// Widget _orderDetails(ctx){

// }

// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';

// class OrderContainer extends StatelessWidget {
//   const OrderContainer({
//     super.key,
//     required this.orderId,
//     required this.time,
//     required this.trackingNumber,
//     required this.quantity,
//     // required this.price,
//     required this.status,
//   });

//   final String orderId;
//   final DateTime time;
//   final int trackingNumber;
//   final int quantity;
//   // final double price;
//   final String status;

//   Color _getStatusColor() {
//     switch (status.toLowerCase()) {
//       case 'delivered':
//         return Colors.green;
//       case 'pending':
//         return Colors.orange;
//       case 'cancelled':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final dateFormatted = DateFormat('dd-MM-yyyy').format(time);

//     return Container(
//       padding: const EdgeInsets.all(16),
//       margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           )
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// --- Top Row: Order ID & Date ---
//           Row(
//             children: [
//               Text(
//                 'Order ID: ${orderId.toString()}',
//                 style:
//                     const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               const Spacer(),
//               Text(
//                 dateFormatted,
//                 style: const TextStyle(color: Colors.grey, fontSize: 14),
//               ),
//             ],
//           ),
//           const SizedBox(height: 15),

//           /// --- Tracking Number ---
//           _buildRow('Tracking number:', trackingNumber.toString()),

//           const SizedBox(height: 15),

//           /// --- Quantity & Amount ---
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               _buildRow('Quantity:', quantity.toString()),
//               // _buildRow('Total Amount:', '\$${price.toStringAsFixed(2)}'),
//             ],
//           ),
//           const SizedBox(height: 15),

//           /// --- Details Button & Status ---
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               OutlinedButton(
//                 child: const Text('Details'),
//                 onPressed: () {
//                   // TODO: Navigate to details page
//                 },
//               ),
//               Row(
//                 children: [
//                   const Text(
//                     'Status: ',
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold, color: Colors.grey),
//                   ),
//                   Text(
//                     status,
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold, color: _getStatusColor()),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildRow(String label, String value) {
//     return Row(
//       children: [
//         Text(
//           label,
//           style: const TextStyle(
//               fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),
//         ),
//         const SizedBox(width: 5),
//         Text(
//           value,
//           style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//         ),
//       ],
//     );
//   }
// }
