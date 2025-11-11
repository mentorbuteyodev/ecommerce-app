import 'package:ecommerse_app/features/order%20confirmation/view/order_confirmation_screen.dart';
import 'package:ecommerse_app/features/checkout/widgets/address_card.dart';
import 'package:ecommerse_app/features/checkout/widgets/checkout_bottom_bar.dart';
import 'package:ecommerse_app/features/checkout/widgets/order_summary_card.dart';
import 'package:ecommerse_app/features/checkout/widgets/payment_method_card.dart';
import 'package:ecommerse_app/utils/app_textstyles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutScreen extends StatelessWidget {
  final bool isDark;
  const CheckoutScreen({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(
            Icons.arrow_back_ios,
            color: isDark ? Colors.grey[300] : Colors.grey[700],
          ),
        ),
        title: Text(
          'Checkout',
          style: AppTextStyle.withColor(
            AppTextStyle.h2,
            isDark ? Colors.grey[300]! : Colors.grey[700]!,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Shipping Address
            _buildSectionTitle(context, 'Shipping Address'),

            const SizedBox(height: 16),

            // Address Details
            AddressCard(isDark: isDark),

            const SizedBox(height: 24.0),

            // Payment Method
            _buildSectionTitle(context, 'Payment Method'),

            const SizedBox(height: 16),

            //
            PaymentMethodCard(isDark: isDark),

            const SizedBox(height: 24.0),

            // Payment Method
            _buildSectionTitle(context, 'Order Summary'),

            const SizedBox(height: 16),

            //
            OrderSummaryCard(isDark: isDark),
          ],
        ),
      ),
      bottomNavigationBar: CheckoutBottomBar(
        isDark: isDark,
        totalAmount: 127960.00,
        onPlaceOrder: () {
          // generate a random order number (in real app, this would come from backend)
          final orderNumber =
              'ORD${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

          Get.to(
            () => OrderConfirmationScreen(
              isDark: isDark,
              orderNumber: orderNumber,
              totalAmount: 127960.00,
            ),
          );
        },
      ),
    );
  }

  // Build Shipping Address
  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: AppTextStyle.withColor(
        AppTextStyle.h3,
        Theme.of(context).textTheme.bodyLarge!.color!,
      ),
    );
  }
}
