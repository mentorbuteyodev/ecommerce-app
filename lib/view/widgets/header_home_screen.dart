import 'package:ecommerse_app/controller/theme_controller.dart';
import 'package:ecommerse_app/view/cart_screen.dart';
import 'package:ecommerse_app/features/notifications/view/notification_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HeaderHomeScreen extends StatelessWidget {
  const HeaderHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Row(
        children: [
          // User avatar
          CircleAvatar(
            radius: 20,
            backgroundImage: AssetImage('assets/images/avatar.jpg'),
          ),

          SizedBox(width: 12),

          // Greeting text
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, Mentor',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                'Good Morning',
                style: TextStyle(
                  color: isDark ? Colors.grey[300] : Colors.grey[800],
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          // Spacer to push notification icon to the right
          Spacer(),

          // Notification icon
          IconButton(
            icon: Icon(Icons.notifications_outlined),
            onPressed: () => Get.to(() => NotificationScreen()),
          ),

          // Cart icon
          IconButton(
            icon: Icon(Icons.shopping_bag_outlined),
            onPressed: () => Get.to(() => CartScreen()),
          ),

          // Theme toggle icon
          GetBuilder<ThemeController>(
            builder: (themeController) => IconButton(
              icon: Icon(
                themeController.isDarkMode
                    ? Icons.wb_sunny_outlined
                    : Icons.nightlight_round_outlined,
              ),
              onPressed: () {
                themeController.toggleTheme();
              },
            ),
          ),
        ],
      ),
    );
  }
}
