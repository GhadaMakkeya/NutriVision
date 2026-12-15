import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';
import 'package:nutrivision/features/nutrition_charts/data/models/chart_data.dart';
import 'package:nutrivision/features/nutrition_charts/presentation/widgets/charts_body.dart';
import 'package:nutrivision/generated/l10n.dart';

class NutritionCharts extends StatefulWidget {
  const NutritionCharts({
    super.key,
    required this.userId,
    required this.firestoreService,
  });

  final String userId;
  final FirestoreService firestoreService;

  @override
  State<NutritionCharts> createState() => _NutritionChartsState();
}

class _NutritionChartsState extends State<NutritionCharts> {
  late final Stream<List<SavedMeal>> _mealsStream;
  ChartPeriod _selectedPeriod = ChartPeriod.week;

  @override
  void initState() {
    super.initState();
    _mealsStream = widget.firestoreService.watchMeals(widget.userId);
  }

  void _onPeriodChanged(int index) {
    setState(() => _selectedPeriod = ChartPeriod.values[index]);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<CustomAppColors>()!;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text(S.of(context).nutritionChartsTitle),
      ),
      body: SafeArea(
        child: StreamBuilder<List<SavedMeal>>(
          stream: _mealsStream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const _ErrorView();
            }

            if (!snapshot.hasData) {
              return Center(
                child: CircularProgressIndicator(color: colors.success),
              );
            }

            return ChartsBody(
              meals: snapshot.data!,
              period: _selectedPeriod,
              onPeriodChanged: _onPeriodChanged,
            );
          },
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<CustomAppColors>()!;
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.r),
        child: Text(
          S.of(context).failedToLoadNutritionCharts,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(color: colors.error),
        ),
      ),
    );
  }
}
