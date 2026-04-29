import 'package:flutter/material.dart';

import 'components/favorites_placeholder.dart';
import 'components/food_log.dart';
import 'components/food_search_placeholder.dart';

class NutritionView extends StatelessWidget {
  const NutritionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            FoodLogSection(),
            SizedBox(height: 16),
            SearchAndScanSection(),
            SizedBox(height: 16),
            FavoritesSection(),
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
