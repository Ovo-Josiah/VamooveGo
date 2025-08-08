// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:vamoovego/Screens/main_page/home_screen/sub_screen/delivered_screen.dart';
// import 'package:vamoovego/shared/vamoo_color.dart';
// // import 'package:go_router/go_router.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// // (249, 249, 249, 1)
// // rgba(249, 249, 249, 1)
// class _HomeScreenState extends State<HomeScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: const Color.fromRGBO(249, 249, 249, 1.0),
//       appBar: AppBar(
//         backgroundColor: VamoovegoColor.primaryColor,
//         leading: IconButton(
//           onPressed: () => context.go('/sign-in'),
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//         ),
//         actions: [Icon(Icons.person_2, color: Colors.white)],
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(
//             horizontal: width * 0.05,
//             vertical: height * 0.001,
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               SizedBox(
//                 height: height * 0.02,
//               ),
//               Text('Orders',
//                   style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
//               // SingleChildScrollView(
//               //   child: SizedBox(
//               //     height: height * 0.8,
//               //     child: ListView.builder(
//               //         itemBuilder: (context, index) => OrderContainer(),
//               //         itemCount: 10,
//               //         shrinkWrap: true),
//               //   ),
//               // ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../shared/vamoo_color.dart';
import 'sub_screen/delivered_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: VamoovegoColor.primaryColor,
          leading: IconButton(
            onPressed: () => context.go('/sign-in'),
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          actions: [Icon(Icons.person_2, color: Colors.white)],
          bottom: TabBar(
            labelColor: Colors.white,
            // isScrollable: true,
            unselectedLabelColor: Colors.white,

            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Delivered'),
              Tab(text: 'Pending'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Center(child: Text('All Orders')),
            DeliveredScreen(),
            Center(child: Text('Pending Orders')),
          ],
        ),
      ),
    );
  }
}
