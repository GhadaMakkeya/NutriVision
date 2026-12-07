import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import '../../domain/repos/add_meal_repository.dart';
import 'add_meal_state.dart';

class AddMealCubit extends Cubit<AddMealState> {
  AddMealCubit(
    this._repository, {
    ImagePicker? imagePicker,
  })  : _imagePicker = imagePicker ?? ImagePicker(),
        super(const AddMealInitial());

  final AddMealRepository _repository;
  final ImagePicker _imagePicker;

  MealInputMethod _inputMethod = MealInputMethod.text;
  String? _imagePath;

  MealInputMethod get inputMethod => _inputMethod;
  String? get currentImagePath => _imagePath;

  void selectInputMethod(MealInputMethod method) {
    if (isClosed || state is AddMealLoading || _inputMethod == method) return;
    _inputMethod = method;
    emit(AddMealInitial(inputMethod: _inputMethod, imagePath: _imagePath));
  }

  void clearValidationError() {
    if (isClosed || state is! AddMealFailure) return;
    emit(AddMealInitial(inputMethod: _inputMethod, imagePath: _imagePath));
  }

  Future<void> pickImage(ImageSource source) async {
    if (isClosed || state is AddMealLoading) return;
    try {
      final pickedFile = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1024,
        imageQuality: 80,
      );

      if (pickedFile == null || isClosed) return;

      _inputMethod = MealInputMethod.image;
      _imagePath = pickedFile.path;
      emit(AddMealInitial(inputMethod: _inputMethod, imagePath: _imagePath));
    } catch (_) {
      // Gracefully handle permission denials or platform cancels without crashing.
    }
  }

  void removeImage() {
    if (isClosed || state is AddMealLoading) return;
    _imagePath = null;
    emit(AddMealInitial(inputMethod: _inputMethod, imagePath: _imagePath));
  }

  Future<void> analyzeMeal({required String description}) async {
    if (isClosed || state is AddMealLoading) return;

    switch (_inputMethod) {
      case MealInputMethod.text:
        final trimmed = description.trim();
        if (trimmed.isEmpty) {
          emit(
            AddMealFailure(
              inputMethod: _inputMethod,
              imagePath: _imagePath,
              failure: const AppFailure(
                code: FailureCode.mealDescriptionRequired,
              ),
            ),
          );
          return;
        }
        await _runAnalysis(description: trimmed);

      case MealInputMethod.image:
        final hasImage = _imagePath != null && _imagePath!.trim().isNotEmpty;
        if (!hasImage) {
          emit(
            AddMealFailure(
              inputMethod: _inputMethod,
              imagePath: _imagePath,
              failure: const AppFailure(code: FailureCode.mealImageRequired),
            ),
          );
          return;
        }
        await _runAnalysis(imagePath: _imagePath);
    }
  }

  Future<void> _runAnalysis({
    String? description,
    String? imagePath,
  }) async {
    emit(AddMealLoading(inputMethod: _inputMethod, imagePath: _imagePath));

    final result = await _repository.analyzeMeal(
      imagePath: imagePath,
      description: description,
    );

    if (isClosed) return;

    result.when(
      onSuccess: (analysis) {
        emit(
          AddMealSuccess(
            inputMethod: _inputMethod,
            analysis: analysis,
            imagePath: imagePath,
          ),
        );
      },
      onError: (failure) {
        emit(
          AddMealFailure(
            inputMethod: _inputMethod,
            imagePath: _imagePath,
            failure: failure,
          ),
        );
      },
    );
  }

  void resetStateAfterNavigation() {
    if (isClosed) return;
    emit(AddMealInitial(inputMethod: _inputMethod, imagePath: _imagePath));
  }
}
