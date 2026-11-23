import 'package:flutter/material.dart';
import 'package:nutrivision/features/home/presentation/widgets/calories_card.dart';
import 'package:nutrivision/features/home/presentation/widgets/quick_actions_card.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good morning, Aya!',
                  style: textTheme.titleMedium,
                ),
                Text(
                  'Small steps make big changes.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.muted,
                  ),
                ),
              ],
            ),
            CircleAvatar(
              radius: 25,
              backgroundColor: colors.primary100,
              foregroundColor: colors.primary700,
              child: const Icon(Icons.person),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SearchBar(
                padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
                  EdgeInsets.fromLTRB(16, 8, 16, 8),
                ),
                leading: const Icon(Icons.search),
                hintText: 'Search for meals, recipes, or nutrients',
                controller: TextEditingController(),
                elevation: const WidgetStatePropertyAll(0),
                backgroundColor: WidgetStatePropertyAll(colors.surface),
                surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
                side: WidgetStatePropertyAll(
                  BorderSide(color: colors.border),
                ),
              ),
              const SizedBox(height: 20),
              const SizedBox(height: 20),

              const CaloriesCard(),
              const SizedBox(height: 20),

              const Text(
                "Quick Actions",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  QuickActionsCard(title: 'Add Meal', icon: Icons.restaurant),
                  QuickActionsCard(
                    title: 'View History',
                    icon: Icons.auto_awesome,
                  ),
                  QuickActionsCard(title: 'View Charts', icon: Icons.bar_chart),
                ],
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  const Text(
                    "Recent Meals",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  TextButton(onPressed: () {}, child: const Text("View All")),
                ],
              ),

              const SizedBox(height: 10),

              
            ],
          ),
        ),
      ),
    );
  }
}
