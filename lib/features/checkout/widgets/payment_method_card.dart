import 'package:ecommerse_app/utils/app_textstyles.dart';
import 'package:flutter/material.dart';

class PaymentMethodCard extends StatelessWidget {
  final bool isDark;
  const PaymentMethodCard({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.2)
                : Colors.grey.withValues(alpha: 0.1),
            blurRadius: 8.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          //
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Image.asset(
              'assets/images/mastercard.png',
              height: 24.0,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12.0),

          //
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //
                _paymentInfo(context, 'Visa ending in 4242', false),

                const SizedBox(height: 4.0),

                //
                _paymentInfo(context, 'Expires 12/24', true),
              ],
            ),
          ),

          // Edit Button
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.edit_outlined,
              color: Theme.of(context).primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentInfo(BuildContext context, String info, bool isSubTitle) {
    return Text(
      info,
      style: AppTextStyle.withColor(
        isSubTitle ? AppTextStyle.bodySmall : AppTextStyle.bodyLarge,
        isSubTitle
            ? isDark
                  ? Colors.grey[400]!
                  : Colors.grey[600]!
            : Theme.of(context).textTheme.bodyLarge!.color!,
      ),
    );
  }
}
