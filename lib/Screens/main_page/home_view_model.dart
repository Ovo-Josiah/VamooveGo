import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vamoovego/Screens/main_page/home_screen/services/home_services.dart';

class HomeViewModel extends StateNotifier<List<Map<String, dynamic>>> {
  HomeViewModel() : super([]);

  final HomeServices _service = HomeServices();

  Future<void> fetchAllOrders() async {
    try {
      final orders = await _service.getAllOrders();
      print(orders);
      state = orders;
    } catch (e) {
      // Handle error, e.g., log it or show a message
    }
  }
}

final homeViewModelProvider =
    StateNotifierProvider<HomeViewModel, List<Map<String, dynamic>>>(
  (ref) => HomeViewModel(),
);
