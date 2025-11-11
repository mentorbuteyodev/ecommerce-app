import 'package:ecommerse_app/view/widgets/header_home_screen.dart';
import 'package:ecommerse_app/view/widgets/category_chips.dart';
import 'package:ecommerse_app/view/widgets/custome_search_bar.dart';
import 'package:ecommerse_app/view/widgets/popular_product.dart';
import 'package:ecommerse_app/view/widgets/product_grid.dart';
import 'package:ecommerse_app/view/widgets/sale_banner.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header section
            HeaderHomeScreen(),

            // Search bar
            CustomeSearchBar(),

            // Category Chips
            CategoryChips(),

            // Sale Banner
            SaleBanner(),

            // Popular Products Section
            PopularProduct(),

            // Product Grid
            Expanded(child: ProductGrid()),
          ],
        ),
      ),
    );
  }
}
