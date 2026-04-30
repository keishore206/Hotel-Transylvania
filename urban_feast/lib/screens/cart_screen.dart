import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/order_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/cart_item_widget.dart';
import '../widgets/delivery_time_banner.dart';
import '../utils/app_theme.dart';
import '../utils/delivery_utils.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Your Shopping Cart'),
      ),
      body: cart.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined,
                      size: 80, color: Colors.grey[300]),
                  const SizedBox(height: 16),
                  Text(
                    'Your cart is empty',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[500],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Add items from a restaurant to get started',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[400],
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                // Cart items
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.only(bottom: 16),
                    children: [
                      // Restaurant name
                      if (cart.restaurantName != null)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                          child: Row(
                            children: [
                              const Icon(Icons.restaurant,
                                  size: 18, color: AppTheme.primaryColor),
                              const SizedBox(width: 8),
                              Text(
                                cart.restaurantName!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      // Items
                      ...cart.items.map(
                        (item) => CartItemWidget(
                          cartItem: item,
                          onIncrement: () {
                            cart.incrementQuantity(item.menuItem.id);
                          },
                          onDecrement: () {
                            cart.decrementQuantity(item.menuItem.id);
                          },
                        ),
                      ),
                      // Delivery window banner
                      const Padding(
                        padding: EdgeInsets.all(16),
                        child: DeliveryTimeBanner(),
                      ),
                    ],
                  ),
                ),
                // Bottom checkout section
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(24)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 30,
                        offset: const Offset(0, -8),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildPriceRow('Subtotal', '₹${cart.subtotal.toInt()}'),
                      const SizedBox(height: 8),
                      _buildPriceRow(
                          'Delivery Fee', '₹${cart.deliveryFee.toInt()}'),
                      const SizedBox(height: 12),
                      Divider(color: Colors.grey[100]),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            '₹${cart.total.toInt()}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton.icon(
                          onPressed: () => _checkout(context),
                          icon: const Text('Checkout'),
                          label: const Icon(Icons.arrow_forward),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primaryColor,
                            foregroundColor: Colors.white,
                            elevation: 8,
                            shadowColor:
                                AppTheme.primaryColor.withValues(alpha: 0.3),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildPriceRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.grey[500],
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  void _checkout(BuildContext context) {
    final cart = context.read<CartProvider>();
    final auth = context.read<AuthProvider>();
    final orderProvider = context.read<OrderProvider>();

    if (!DeliveryUtils.isOrderWindowOpen()) {
      Navigator.pushNamed(context, '/delivery-notice');
      return;
    }

    // Place order
    orderProvider
        .placeOrder(
      userId: auth.user?.userId ?? 'guest',
      items: cart.items,
      totalPrice: cart.total,
      restaurantName: cart.restaurantName ?? 'Restaurant',
    )
        .then((order) {
      if (order != null) {
        cart.clearCart();
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/order-confirmation',
          (route) => route.isFirst,
          arguments: order,
        );
      }
    });
  }
}
