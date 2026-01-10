import 'package:supabase_flutter/supabase_flutter.dart';

class HomeServices {
  final supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getAllOrders() async {
    try {
      final response = await supabase.from('orders').select();
      print(response);
      return response ?? [];
    } catch (e) {
      rethrow;
    }
  }
}
