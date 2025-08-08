import 'package:go_router/go_router.dart';
import 'package:vamoovego/Screens/auth_screen/forgot_password/forgot_password_screen.dart';
import 'package:vamoovego/Screens/main_page/home_screen/home_screen.dart';
import '../Screens/auth_screen/sign_up_screen/sign_up_screen.dart';
import '../Screens/splash_screen/splash_screen.dart';
import '../Screens/auth_screen/sign_in/sign_in_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/sign-up',
      builder: (context, state) => const SignUpScreen(),
    ),
    GoRoute(
      path: '/sign-in',
      builder: (context, state) => const SignInScreen(),
    ),
    GoRoute(
      path: '/forgot-passowrd',
      builder: (context, state) => const ForgotPasswordScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
  ],
);
