import 'package:go_router/go_router.dart';
import '../features/splash/screens/splash_screen.dart';
import '../features/onboarding/screens/onboarding_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/register_screen.dart';
import '../features/dashboard/screens/dashboard_screen.dart';
import '../features/posts/screens/create_post_screen.dart';
import '../features/subscription/screens/subscription_screen.dart';
import '../features/analytics/screens/analytics_screen.dart';
import '../features/profile/screens/profile_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    // '/login' is used by splash_screen.dart on returning users
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    // '/' kept as alias so any legacy go('/') calls still work
    GoRoute(
      path: '/',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/dashboard',
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      path: '/create-post',
      builder: (context, state) => const CreatePostScreen(),
    ),
    GoRoute(
     path: '/subscription',
     builder: (context, state) => const SubscriptionScreen(),
),
    GoRoute(
     path: '/analytics',
     builder: (context, state) => const AnalyticsScreen(),
),
    GoRoute(
     path: '/profile',
     builder: (context, state) => const ProfileScreen(),
),
  ],
);