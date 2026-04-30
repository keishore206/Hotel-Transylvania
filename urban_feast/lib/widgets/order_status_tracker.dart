import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../utils/app_theme.dart';

class OrderStatusTracker extends StatelessWidget {
  final OrderStatus currentStatus;

  const OrderStatusTracker({
    super.key,
    required this.currentStatus,
  });

  static const List<_TrackingStep> _steps = [
    _TrackingStep(
      title: 'Order Placed',
      icon: Icons.check,
      status: OrderStatus.placed,
    ),
    _TrackingStep(
      title: 'Preparing',
      icon: Icons.restaurant,
      status: OrderStatus.preparing,
    ),
    _TrackingStep(
      title: 'Picked Up From Providence Mall',
      icon: Icons.shopping_bag,
      status: OrderStatus.pickedUp,
    ),
    _TrackingStep(
      title: 'On The Way to Madagadipet',
      icon: Icons.two_wheeler,
      status: OrderStatus.onTheWay,
    ),
    _TrackingStep(
      title: 'Delivered',
      icon: Icons.home,
      status: OrderStatus.delivered,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final currentIndex = currentStatus.index;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Text(
            'ORDER STATUS',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
              color: Colors.grey[500],
            ),
          ),
        ),
        ...List.generate(_steps.length, (index) {
          final step = _steps[index];
          final isDone = index < currentIndex;
          final isCurrent = index == currentIndex;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Stepper indicator column
                SizedBox(
                  width: 40,
                  child: Column(
                    children: [
                      // Top connector line
                      if (index > 0)
                        Container(
                          width: 2,
                          height: 24,
                          decoration: BoxDecoration(
                            color: isDone || isCurrent
                                ? AppTheme.primaryColor
                                : Colors.grey[200],
                            borderRadius: BorderRadius.circular(1),
                          ),
                        ),
                      // Circle indicator
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isDone
                              ? AppTheme.primaryColor
                              : isCurrent
                                  ? Colors.white
                                  : Colors.grey[100],
                          border: isCurrent
                              ? Border.all(
                                  color: AppTheme.primaryColor,
                                  width: 2,
                                )
                              : null,
                          boxShadow: isDone || isCurrent
                              ? [
                                  BoxShadow(
                                    color: AppTheme.primaryColor.withValues(alpha: isDone ? 0.2 : 0.1),
                                    blurRadius: 8,
                                    spreadRadius: 2,
                                  ),
                                ]
                              : null,
                        ),
                        child: Icon(
                          isDone ? Icons.check : step.icon,
                          size: 18,
                          color: isDone
                              ? Colors.white
                              : isCurrent
                                  ? AppTheme.primaryColor
                                  : Colors.grey[400],
                        ),
                      ),
                      // Bottom connector line
                      if (index < _steps.length - 1)
                        Container(
                          width: 2,
                          height: 24,
                          decoration: BoxDecoration(
                            color: isDone
                                ? AppTheme.primaryColor
                                : Colors.grey[200],
                            borderRadius: BorderRadius.circular(1),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                // Text content
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      top: index == 0 ? 4 : 28,
                      bottom: 4,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          step.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: isDone || isCurrent
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: isCurrent
                                ? AppTheme.primaryColor
                                : isDone
                                    ? const Color(0xFF1E293B)
                                    : Colors.grey[500],
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          isDone
                              ? 'Completed'
                              : isCurrent
                                  ? 'In Progress'
                                  : 'Pending',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class _TrackingStep {
  final String title;
  final IconData icon;
  final OrderStatus status;

  const _TrackingStep({
    required this.title,
    required this.icon,
    required this.status,
  });
}
