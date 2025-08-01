import 'package:go_router/go_router.dart';

import '../Screens/splash_screen/splash_screen.dart';
import '../Screens/sign_in/sign_in_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/sign-in',
      builder: (context, state) => const SignInScreen(),
    ),
  ],
);
