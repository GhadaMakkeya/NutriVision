import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';

abstract class MealHistoryRepository {
  Stream<List<SavedMeal>> watchMeals(String userId);

  Future<void> deleteMeal({
    required String userId,
    required String mealId,
  });
}