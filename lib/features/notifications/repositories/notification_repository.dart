import 'package:ecommerse_app/features/notifications/model/notification_type.dart';

class NotificationRepository {
  List<NotificationItem> getNotification() {
    return [
      NotificationItem(
        title: 'Order Confirmed',
        message: 'Your order #22342 has been confirmed and is being processed.',
        time: '2 minutes ago',
        type: NotificationType.order,
        isRead: false,
      ),
      NotificationItem(
        title: 'Special Offer!',
        message: 'Get 20% off on all shoes this weekend!',
        time: '1 hour ago',
        type: NotificationType.promo,
        isRead: true,
      ),
      NotificationItem(
        title: 'Out for Delivered',
        message: 'Your order #22342 is out for delivery',
        time: '2 hours ago',
        type: NotificationType.delivery,
        isRead: true,
      ),
      NotificationItem(
        title: 'Payment Successful',
        message: 'Payment for order #43235 was successful.',
        time: '3 hours ago',
        type: NotificationType.payment,
        isRead: true,
      ),
    ];
  }
}
