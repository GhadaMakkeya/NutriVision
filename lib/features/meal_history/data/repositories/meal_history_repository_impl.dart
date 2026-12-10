
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/features/add_meal/data/models/saved_meal.dart';
import 'package:nutrivision/features/meal_history/domain/repositories/meal_history_repository.dart';

class MealHistoryRepositoryImpl implements MealHistoryRepository {
  final FirestoreService _firestoreService;

  MealHistoryRepositoryImpl(this._firestoreService);

  @override
  Stream<List<SavedMeal>> watchMeals(String userId) {
    return _firestoreService.watchMeals(userId);
  }

  @override
  Future<void> deleteMeal({
    required String userId,
    required String mealId,
  }) {
    return _firestoreService.deleteMeal(
      userId: userId,
      mealId: mealId,
    );
  }
}
