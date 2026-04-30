import 'package:flutter/material.dart';
import '../models/restaurant_model.dart';
import '../models/menu_item_model.dart';
import '../utils/constants.dart';

class RestaurantProvider extends ChangeNotifier {
  List<Restaurant> _restaurants = [];
  List<MenuItem> _menuItems = [];
  bool _isLoading = false;
  String _searchQuery = '';

  List<Restaurant> get restaurants {
    if (_searchQuery.isEmpty) return _restaurants;
    return _restaurants
        .where((r) =>
            r.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            r.cuisine.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  List<MenuItem> get menuItems => _menuItems;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;

  RestaurantProvider() {
    loadRestaurants();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> loadRestaurants() async {
    _isLoading = true;
    notifyListeners();

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Use mock data — replace with Firestore in production
    _restaurants = MockData.restaurants;
    _isLoading = false;
    notifyListeners();
  }

  Future<List<MenuItem>> getMenuForRestaurant(String restaurantId) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 300));

    _menuItems = MockData.menus[restaurantId] ?? [];
    _isLoading = false;
    notifyListeners();
    return _menuItems;
  }

  Restaurant? getRestaurantById(String id) {
    try {
      return _restaurants.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }

  List<String> getCategoriesForRestaurant(String restaurantId) {
    final items = MockData.menus[restaurantId] ?? [];
    return items.map((i) => i.category).toSet().toList();
  }

  List<MenuItem> getMenuByCategory(String restaurantId, String category) {
    final items = MockData.menus[restaurantId] ?? [];
    return items.where((i) => i.category == category).toList();
  }
}
