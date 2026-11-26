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

  String? _imagePath;
  String? get currentImagePath => _imagePath;

  Future<void> pickImage(ImageSource source) async {
    try {
      final pickedFile = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1024,
        imageQuality: 80,
      );

      if (pickedFile == null) return;

      _imagePath = pickedFile.path;
      emit(AddMealImageSelected(_imagePath!));
    } catch (_) {
      // Gracefully handle permission denials or platform cancels without crashing
    }
  }

  void removeImage() {
    _imagePath = null;
    emit(const AddMealInitial());
  }

  Future<void> analyzeMeal({required String description}) async {
    if (isClosed || state is AddMealLoading) return;

    final hasImage = _imagePath != null && _imagePath!.trim().isNotEmpty;
    final hasDescription = description.trim().isNotEmpty;

    if (!hasImage && !hasDescription) {
      emit(
        const AddMealFailure(
          AppFailure(
            code: FailureCode.invalidInput,
            customMessage: 'Describe your meal or add a photo',
          ),
        ),
      );
      return;
    }

    emit(const AddMealLoading());

    final result = await _repository.analyzeMeal(
      imagePath: _imagePath,
      description: description,
    );

    if (isClosed) return;

    result.when(
      onSuccess: (analysis) {
        emit(AddMealSuccess(analysis: analysis, imagePath: _imagePath));
      },
      onError: (failure) {
        emit(AddMealFailure(failure));
      },
    );
  }

  void resetStateAfterNavigation() {
    if (_imagePath != null && _imagePath!.isNotEmpty) {
      emit(AddMealImageSelected(_imagePath!));
    } else {
      emit(const AddMealInitial());
    }
  }
}
