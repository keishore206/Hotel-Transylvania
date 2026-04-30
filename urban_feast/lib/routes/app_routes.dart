import 'package:flutter/material.dart';
import '../models/restaurant_model.dart';
import '../models/order_model.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/main_navigation.dart';
import '../screens/restaurant_menu_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/order_confirmation_screen.dart';
import '../screens/track_order_screen.dart';
import '../screens/order_history_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/delivery_window_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String main = '/main';
  static const String restaurant = '/restaurant';
  static const String cart = '/cart';
  static const String orderConfirmation = '/order-confirmation';
  static const String trackOrder = '/track-order';
  static const String orderHistory = '/order-history';
  static const String profile = '/profile';
  static const String deliveryNotice = '/delivery-notice';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case main:
        return MaterialPageRoute(builder: (_) => const MainNavigation());

      case restaurant:
        final restaurant = settings.arguments as Restaurant;
        return MaterialPageRoute(
          builder: (_) => RestaurantMenuScreen(restaurant: restaurant),
        );

      case cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());

      case orderConfirmation:
        final order = settings.arguments as AppOrder;
        return MaterialPageRoute(
          builder: (_) => OrderConfirmationScreen(order: order),
        );

      case trackOrder:
        final order = settings.arguments as AppOrder;
        return MaterialPageRoute(
          builder: (_) => TrackOrderScreen(order: order),
        );

      case orderHistory:
        return MaterialPageRoute(
            builder: (_) => const OrderHistoryScreen());

      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case deliveryNotice:
        return MaterialPageRoute(
            builder: (_) => const DeliveryWindowScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
