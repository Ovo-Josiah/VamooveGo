import 'package:supabase_flutter/supabase_flutter.dart';

class SignInService {
  final supabase = Supabase.instance.client;

  Future<Map<String, dynamic>> signInUser({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      if (response.user?.id == null) {
        throw Exception('Sign-in failed: User Not Found');
      }
      return response.user!.toJson();
    } catch (e) {
      rethrow;
    }
  }
}
