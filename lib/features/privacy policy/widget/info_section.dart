import 'package:ecommerse_app/features/privacy%20policy/model/policy.dart';
import 'package:ecommerse_app/features/terms%20of%20service/model/terms.dart';
import 'package:ecommerse_app/utils/app_textstyles.dart';
import 'package:flutter/material.dart';

class InfoSection extends StatelessWidget {
  final Policy? policy;
  final Terms? terms;
  final bool isPolicy;
  final bool isDark;

  const InfoSection({
    super.key,
    this.policy,
    required this.isDark,
    this.terms,
    required this.isPolicy,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24.0),
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.2)
                : Colors.grey.withValues(alpha: 0.2),
            blurRadius: 8.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // title
          Text(
            isPolicy ? policy!.title : terms!.title,
            style: AppTextStyle.withColor(
              AppTextStyle.h3,
              Theme.of(context).textTheme.bodyLarge!.color!,
            ),
          ),

          const SizedBox(height: 12),

          // Content
          Text(
            isPolicy ? policy!.content : terms!.content,
            style: AppTextStyle.withColor(
              AppTextStyle.bodyMedium,
              isDark ? Colors.grey[300]! : Colors.grey[700]!,
            ),
          ),
        ],
      ),
    );
  }
}
