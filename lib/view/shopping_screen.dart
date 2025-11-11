import 'package:ecommerse_app/utils/app_textstyles.dart';
import 'package:ecommerse_app/view/widgets/category_chips.dart';
import 'package:ecommerse_app/view/widgets/filter_bottom_sheet.dart';
import 'package:ecommerse_app/view/widgets/product_grid.dart';
import 'package:flutter/material.dart';

class ShoppingScreen extends StatelessWidget {
  const ShoppingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Shopping',
          style: AppTextStyle.withColor(
            AppTextStyle.h2,
            isDark ? Colors.grey[300]! : Colors.grey[700]!,
          ),
        ),
        actions: [
          // Search Icon
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.search,
              color: isDark ? Colors.grey[300] : Colors.grey[700],
            ),
          ),

          // Filter Icon
          IconButton(
            onPressed: () => FilterBottomSheet.show(context),
            icon: Icon(
              Icons.filter_list,
              color: isDark ? Colors.grey[300] : Colors.grey[700],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Category
          Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: CategoryChips(),
          ),

          // Products
          Expanded(child: ProductGrid()),
        ],
      ),
    );
  }
}
