import 'package:ecommerse_app/features/my%20orders/view/screens/my_order_screen.dart';
import 'package:ecommerse_app/utils/app_textstyles.dart';
import 'package:ecommerse_app/view/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:lottie/lottie.dart';

class OrderConfirmationScreen extends StatelessWidget {
  final bool isDark;
  final String orderNumber;
  final double totalAmount;

  const OrderConfirmationScreen({
    super.key,
    required this.isDark,
    required this.orderNumber,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //
                Lottie.asset(
                  'assets/animations/order_success.json',
                  width: 200,
                  height: 200,
                  repeat: false,
                ),

                const SizedBox(height: 24.0),

                //
                Text(
                  'Order Confirmed!',
                  textAlign: TextAlign.center,
                  style: AppTextStyle.withColor(
                    AppTextStyle.h2,
                    isDark ? Colors.white70 : Colors.black87,
                  ),
                ),

                const SizedBox(height: 16.0),

                //
                Text(
                  'Your order #$orderNumber has been successfully placed.',
                  textAlign: TextAlign.center,
                  style: AppTextStyle.withColor(
                    AppTextStyle.bodyLarge,
                    isDark ? Colors.grey[400]! : Colors.grey[600]!,
                  ),
                ),

                const SizedBox(height: 48.0),

                ElevatedButton(
                  onPressed: () => Get.to(() => MyOrderScreen()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16.0,
                      horizontal: 48.0,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Track Order',
                    style: AppTextStyle.withColor(
                      AppTextStyle.buttonMedium,
                      Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 16.0),

                //
                TextButton(
                  onPressed: () => Get.offAll(() => MainScreen()),
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16.0,
                      horizontal: 48.0,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: Theme.of(context).primaryColor,
                        width: 1.0,
                      ),
                    ),
                  ),
                  child: Text(
                    'Shop More',
                    style: AppTextStyle.withColor(
                      AppTextStyle.buttonMedium,
                      Theme.of(context).primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
