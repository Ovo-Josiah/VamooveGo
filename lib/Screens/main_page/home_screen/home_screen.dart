import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vamoovego/Screens/main_page/home_screen/sub_screen/all_orders.dart';
// import 'package:vamoovego/Screens/main_page/home_screen/sub_screen/pending_orders.dart';
import '../../../shared/vamoo_color.dart';
// import 'sub_screen/delivered_screen.dart';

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
            AllOrders(),
            Text('Hello'),
            Text('How far')
            // DeliveredScreen(),
            // PendingOrders(),
          ],
        ),
      ),
    );
  }
}
