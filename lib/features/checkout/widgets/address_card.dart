import 'package:ecommerse_app/utils/app_textstyles.dart';
import 'package:flutter/material.dart';

class AddressCard extends StatelessWidget {
  final bool isDark;
  const AddressCard({super.key, required this.isDark});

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
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(width: 12.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //
                    _addressInfo(context, 'Home', false),

                    const SizedBox(height: 4.0),

                    //
                    _addressInfo(
                      context,
                      '123 Main Street, Apt 48\nNairobi Kenya, NRB 10001',
                      true,
                    ),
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
        ],
      ),
    );
  }

  Widget _addressInfo(BuildContext context, String info, bool isSubTitle) {
    return Text(
      info,
      style: AppTextStyle.withColor(
        isSubTitle ? AppTextStyle.bodySmall : AppTextStyle.bodyLarge,
        Theme.of(context).textTheme.bodyLarge!.color!,
      ),
    );
  }
}
