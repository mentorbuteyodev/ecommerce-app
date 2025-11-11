import 'package:ecommerse_app/features/help%20center/widgets/question_card.dart';
import 'package:ecommerse_app/utils/app_textstyles.dart';
import 'package:flutter/material.dart';

class PopularQuestionsSection extends StatelessWidget {
  const PopularQuestionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Helper Center Title
          Text(
            'Popular Questions',
            style: AppTextStyle.withColor(
              AppTextStyle.h3,
              Theme.of(context).textTheme.bodyLarge!.color!,
            ),
          ),

          const SizedBox(height: 16.0),

          // Question One
          QuestionCard(
            title: 'How to track my order?',
            icon: Icons.local_shipping_outlined,
          ),

          const SizedBox(height: 12),

          // Question Two
          QuestionCard(
            title: 'How to return an item?',
            icon: Icons.shop_two_outlined,
          ),
        ],
      ),
    );
  }
}
