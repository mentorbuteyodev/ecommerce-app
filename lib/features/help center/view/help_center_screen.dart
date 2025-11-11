import 'package:ecommerse_app/features/help%20center/widgets/contact_support_section.dart';
import 'package:ecommerse_app/features/help%20center/widgets/help_categories_section.dart';
import 'package:ecommerse_app/features/help%20center/widgets/popular_questions_section.dart';
import 'package:ecommerse_app/utils/app_textstyles.dart';
import 'package:ecommerse_app/view/constants/is_dark.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Check Theme Mode
    final isDark = isDarkMode(context);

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
          'Help Center',
          style: AppTextStyle.withColor(
            AppTextStyle.h2,
            isDark ? Colors.grey[300]! : Colors.grey[700]!,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search bar
            _buildSearchBar(context, isDark),

            const SizedBox(height: 24.0),

            // Popular Questions
            PopularQuestionsSection(),

            const SizedBox(height: 24.0),

            // Help Categories
            HelpCategoriesSection(),

            const SizedBox(height: 24),

            // Contact Support Section
            const ContactSupportSection(),
          ],
        ),
      ),
    );
  }

  // Search Bar
  Widget _buildSearchBar(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          //
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.2)
                : Colors.grey.withValues(alpha: 0.1),
            blurRadius: 8.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search for help',
          hintStyle: AppTextStyle.withColor(
            AppTextStyle.bodyMedium,
            isDark ? Colors.grey[400]! : Colors.grey[600]!,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: isDark ? Colors.grey[400]! : Colors.grey[700],
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Theme.of(context).cardColor,
        ),
      ),
    );
  }
}
