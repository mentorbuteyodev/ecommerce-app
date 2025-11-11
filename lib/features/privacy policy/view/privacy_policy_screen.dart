import 'package:ecommerse_app/features/privacy%20policy/repositories/policy_repository.dart';
import 'package:ecommerse_app/features/privacy%20policy/widget/info_section.dart';
import 'package:ecommerse_app/utils/app_textstyles.dart';
import 'package:ecommerse_app/view/constants/is_dark.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/utils.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  final PolicyRepository _policyRepository = PolicyRepository();
  PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Check Theme
    final isDark = isDarkMode(context);
    // Screen Size
    final screenSize = MediaQuery.of(context).size;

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
          'Privacy Policy',
          style: AppTextStyle.withColor(
            AppTextStyle.h2,
            isDark ? Colors.grey[300]! : Colors.grey[700]!,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(screenSize.width * 0.06),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Info Section
              _buildPolicy(isDark),

              const SizedBox(height: 16.0),

              // Last Updated
              Center(
                child: Text(
                  'Last updated: March 2025',
                  style: AppTextStyle.withColor(
                    AppTextStyle.bodySmall,
                    isDark ? Colors.grey[400]! : Colors.grey[700]!,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Build Policy
  Widget _buildPolicy(bool isDark) {
    // policy
    final policy = _policyRepository.getPolicy();

    return ListView.builder(
      itemCount: policy.length,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) =>
          InfoSection(policy: policy[index], isDark: isDark, isPolicy: true),
    );
  }
}
