import 'package:go_router/go_router.dart';
import 'package:flutter_application_1/screens/login_screen.dart';
import 'package:flutter_application_1/screens/inicio_screen.dart';
import 'package:flutter_application_1/screens/products_list_screen.dart';
import 'package:flutter_application_1/screens/home_screen.dart';
import 'package:flutter_application_1/screens/add_screen.dart';
import 'package:flutter_application_1/screens/edit_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/inicio',
  routes: [
    GoRoute(path: '/inicio', builder: (context, state) => const InicioScreen()),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(
      path: '/products',
      builder: (context, state) => const ProductsListScreen(),
    ),
    GoRoute(
      path: '/home_screen',
      builder: (context, state) {
        final data = state.extra as Map<String, String>;
        return HomeScreen(id: data["id"]!);
      },
    ),
    GoRoute(
      path: '/add_screen',
      builder: (context, state) => const AddScreen(),
    ),
    GoRoute(
      path: '/edit_screen',
      builder: (context, state) {
        final data = state.extra as Map<String, String>;
        return EditScreen(id: data["id"]!);
      },
    ),
  ],
);
