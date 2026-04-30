import 'package:intl/intl.dart';

class DeliveryUtils {
  /// Delivery window is always 12:35 PM - 2:00 PM
  static const int deliveryStartHour = 12;
  static const int deliveryStartMinute = 35;
  static const int deliveryEndHour = 14; // 2:00 PM
  static const int deliveryEndMinute = 0;

  /// Order cutoff is 11:00 AM
  static const int orderCutoffHour = 11;

  /// Order window opens at 2:00 PM (previous day logic)
  static const int orderWindowOpenHour = 14;

  /// Get the delivery date based on current time
  /// If current time <= 11:00 AM → delivery today
  /// If current time > 11:00 AM → delivery tomorrow
  static DateTime getDeliveryDate() {
    final now = DateTime.now();
    if (now.hour > orderCutoffHour ||
        (now.hour == orderCutoffHour && now.minute > 0)) {
      return DateTime(now.year, now.month, now.day + 1);
    }
    return DateTime(now.year, now.month, now.day);
  }

  /// Check if order window is currently open
  /// Orders can be placed between 2:00 PM (prev day) → 11:00 AM (delivery day)
  static bool isOrderWindowOpen() {
    final now = DateTime.now();
    final hour = now.hour;

    // Between 2:00 PM and midnight = open (delivery tomorrow)
    if (hour >= orderWindowOpenHour) return true;

    // Between midnight and 11:00 AM = open (delivery today)
    if (hour < orderCutoffHour) return true;

    // 11:00 AM exact
    if (hour == orderCutoffHour && now.minute == 0) return true;

    // Between 11:01 AM and 1:59 PM = closed
    return false;
  }

  /// Get formatted delivery window text
  static String getDeliveryWindowText() {
    return '12:35 PM – 2:00 PM';
  }

  /// Get formatted delivery date text
  static String getDeliveryDateText() {
    final deliveryDate = getDeliveryDate();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (deliveryDate.isAtSameMomentAs(today)) {
      return 'Today, ${DateFormat('MMMM d').format(deliveryDate)}';
    } else {
      return 'Tomorrow, ${DateFormat('MMMM d').format(deliveryDate)}';
    }
  }

  /// Get full delivery schedule text
  static String getFullDeliveryText() {
    return '${getDeliveryDateText()} • ${getDeliveryWindowText()}';
  }

  /// Get order window status message
  static String getOrderWindowMessage() {
    if (isOrderWindowOpen()) {
      return 'Order now! Delivery ${getDeliveryDateText()} between ${getDeliveryWindowText()}';
    }
    return 'Order window is closed. Opens at 2:00 PM for tomorrow\'s delivery.';
  }
}
