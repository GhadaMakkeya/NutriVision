//
// ProfileCubit — loads the profile from Firestore (users/{uid}) and
// saves name/photo changes back to it, following the same pattern as
// DietaryPreferencesCubit.
//
// The initial state is seeded from Firebase Auth so the profile header
// renders instantly; loadProfile() then replaces it with the Firestore
// values, which are the source of truth.

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/services/imagebb/imagebb_service.dart';
import 'package:nutrivision/core/utils/app_logger.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';

import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._firestore, this._imageBB, this._authRepository)
    : super(_initialState(_authRepository));

  final FirestoreService _firestore;
  final ImageBBService _imageBB;
  final AuthRepository _authRepository;

  /// Whether users/{uid} already exists in Firestore, as of the last
  /// successful load. Decides create vs update on save.
  bool _profileDocExists = false;

  static ProfileState _initialState(AuthRepository authRepository) {
    final user = authRepository.currentUser;
    return ProfileState(
      name: user?.displayName?.trim() ?? '',
      email: user?.email?.trim() ?? '',
      imageUrl: user?.photoURL,
    );
  }

  Future<void> loadProfile() async {
    final user = _authRepository.currentUser;
    if (user == null) {
      emit(state.copyWith(isLoading: false, hasLoadError: true));
      return;
    }
    emit(state.copyWith(isLoading: true, hasLoadError: false));
    try {
      final profile = await _firestore.getUserProfile(user.uid);
      if (isClosed) return;
      _profileDocExists = profile != null;
      emit(
        state.copyWith(
          name: profile != null && profile.name.isNotEmpty
              ? profile.name
              : state.name,
          email: profile != null && profile.email.isNotEmpty
              ? profile.email
              : state.email,
          imageUrl: profile?.imageUrl ?? state.imageUrl,
          isLoading: false,
          hasLoadError: false,
        ),
      );
    } catch (error, stackTrace) {
      AppLogger.log(
        'Failed to load profile: $error\n$stackTrace',
        name: 'ProfileCubit',
      );
      if (isClosed) return;
      // Keep showing the Auth-seeded values; the form stays usable and
      // saving still works through the merge update.
      emit(state.copyWith(isLoading: false, hasLoadError: true));
    }
  }

  void setPickedPhoto(String path) {
    if (isClosed || state.isSaving) return;
    emit(
      state.copyWith(
        pickedPhotoPath: path,
        saveStatus: ProfileSaveStatus.idle,
      ),
    );
  }

  Future<void> save({required String name}) async {
    final user = _authRepository.currentUser;
    if (isClosed || state.isSaving || user == null) return;

    final trimmedName = name.trim();
    emit(
      state.copyWith(isSaving: true, saveStatus: ProfileSaveStatus.idle),
    );

    try {
      var imageUrl = state.imageUrl;
      final pickedPhotoPath = state.pickedPhotoPath;
      if (pickedPhotoPath != null && pickedPhotoPath.isNotEmpty) {
        imageUrl = await _imageBB.uploadImage(pickedPhotoPath);
      }

      if (_profileDocExists || state.hasLoadError) {
        // Merge update: also safe when the document does not exist yet,
        // and never touches createdAt.
        await _firestore.updateUserProfile(
          userId: user.uid,
          name: trimmedName,
          imageUrl: imageUrl,
        );
      } else {
        await _firestore.createUserProfile(
          userId: user.uid,
          name: trimmedName,
          email: state.email.isNotEmpty ? state.email : user.email ?? '',
          imageUrl: imageUrl,
        );
      }
      _profileDocExists = true;

      // Best-effort: keep Firebase Auth in sync so screens that still
      // read Auth show the new name/photo. A failure here must not fail
      // the save — Firestore is the source of truth.
      try {
        await user.updateDisplayName(trimmedName);
        if (imageUrl != null && imageUrl.isNotEmpty) {
          await user.updatePhotoURL(imageUrl);
        }
      } catch (error) {
        AppLogger.log(
          'Could not sync Auth profile: $error',
          name: 'ProfileCubit',
        );
      }

      if (isClosed) return;
      emit(
        state.copyWith(
          name: trimmedName,
          imageUrl: imageUrl,
          clearPickedPhoto: true,
          isSaving: false,
          saveStatus: ProfileSaveStatus.saved,
        ),
      );
    } catch (error, stackTrace) {
      AppLogger.log(
        'Failed to save profile: $error\n$stackTrace',
        name: 'ProfileCubit',
      );
      if (isClosed) return;
      emit(
        state.copyWith(
          isSaving: false,
          saveStatus: ProfileSaveStatus.failed,
        ),
      );
    }
  }
}
