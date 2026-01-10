import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vamoovego/Screens/auth_screen/sign_in/services/sign_in_service.dart';
import 'package:vamoovego/Screens/main_page/home_screen/services/home_services.dart';
import 'package:vamoovego/Screens/main_page/home_view_model.dart';
// import 'package:vegoo/Screens/auth_screen/sign_in/services/sign_in_service.dart';

enum Present { loading }

class SignInViewNotifier extends StateNotifier<bool> {
  SignInViewNotifier()
      : super(
          false,
        );

  final HomeServices _hServie = HomeServices();
  Future<void> fetchAllOrders() async {
    try {
      final orders = await _hServie.getAllOrders();
      print(orders);
    } catch (e) {
      // Handle error, e.g., log it or show a message
    }
  }

  final SignInService _service = SignInService();
  Future<void> signInUser(VoidCallback onSuccess,
      {required String email, required String password}) async {
    try {
      state = true;

      final res = await _service.signInUser(email: email, password: password);
      if (res.isNotEmpty) {
        fetchAllOrders();
        onSuccess();
      }
      // print(res);
    } catch (e) {
      // print(e);
    } finally {
      state = false;
    }
  }
}

final signInViewNotifierProvider =
    StateNotifierProvider<SignInViewNotifier, bool>(
  (ref) => SignInViewNotifier(),
);
