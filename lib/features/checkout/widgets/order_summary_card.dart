import 'package:ecommerse_app/utils/app_textstyles.dart';
import 'package:flutter/material.dart';

class OrderSummaryCard extends StatelessWidget {
  final bool isDark;
  const OrderSummaryCard({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          // First Shadow
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.2)
                : Colors.grey.withValues(alpha: 0.1),
            blurRadius: 8.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          //
          _buildSummaryRow(context, 'Subtotal', 'Ksh. 125,806.00'),

          const SizedBox(height: 8.0),

          //
          _buildSummaryRow(context, 'Shipping', 'Ksh. 250.00'),

          const SizedBox(height: 8.0),

          //
          _buildSummaryRow(context, 'Tax', 'Ksh. 350.00'),

          //
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Divider(),
          ),

          //
          _buildSummaryRow(context, 'Total', 'Ksh. 125,960.00', isTotal: true),
        ],
      ),
    );
  }

  //
  Widget _buildSummaryRow(
    BuildContext context,
    String label,
    String value, {
    bool isTotal = false,
  }) {
    final textStyle = isTotal ? AppTextStyle.h3 : AppTextStyle.bodyLarge;
    final color = isTotal
        ? Theme.of(context).primaryColor
        : Theme.of(context).textTheme.bodyLarge!.color!;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyle.withColor(textStyle, color)),
        Text(value, style: AppTextStyle.withColor(textStyle, color)),
      ],
    );
  }
}
