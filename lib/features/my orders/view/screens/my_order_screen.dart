import 'package:ecommerse_app/features/my%20orders/models/order.dart';
import 'package:ecommerse_app/features/my%20orders/repositories/order_repository.dart';
import 'package:ecommerse_app/features/my%20orders/view/widgets/order_card.dart';
import 'package:ecommerse_app/utils/app_textstyles.dart';
import 'package:ecommerse_app/view/constants/is_dark.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class MyOrderScreen extends StatelessWidget {
  final OrderRepository _repository = OrderRepository();
  MyOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Check Mode
    final isDark = isDarkMode(context);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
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
            'My Orders',
            style: AppTextStyle.withColor(
              AppTextStyle.h2,
              isDark ? Colors.grey[300]! : Colors.grey[700]!,
            ),
          ),
          bottom: TabBar(
            labelColor: Theme.of(context).primaryColor,
            unselectedLabelColor: isDark ? Colors.grey[400] : Colors.grey[600],
            indicatorColor: Theme.of(context).primaryColor,
            tabs: [
              Tab(text: 'Active'),
              Tab(text: 'Completed'),
              Tab(text: 'Cancelled'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Active
            _buildOrderList(context, OrderStatus.active),

            // Completed
            _buildOrderList(context, OrderStatus.completed),

            // Cancelled
            _buildOrderList(context, OrderStatus.cancelled),
          ],
        ),
      ),
    );
  }

  // Order List
  Widget _buildOrderList(BuildContext context, OrderStatus status) {
    // Orders
    final order = _repository.getOrdersByStatus(status);

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: order.length,
      itemBuilder: (context, index) =>
          OrderCard(order: order[index], onViewDetails: () {}),
    );
  }
}
