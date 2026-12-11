import 'package:equatable/equatable.dart';

enum ProfileSaveStatus { idle, saved, failed }

class ProfileState extends Equatable {
  const ProfileState({
    this.name = '',
    this.email = '',
    this.imageUrl,
    this.pickedPhotoPath,
    this.isLoading = true,
    this.hasLoadError = false,
    this.isSaving = false,
    this.saveStatus = ProfileSaveStatus.idle,
  });

  final String name;
  final String email;

  /// Saved profile picture URL (ImageBB or the Auth photo), if any.
  final String? imageUrl;

  /// Local path of a newly picked photo that is not uploaded yet.
  /// Uploaded to ImageBB only when the user presses Save.
  final String? pickedPhotoPath;

  final bool isLoading;
  final bool hasLoadError;
  final bool isSaving;
  final ProfileSaveStatus saveStatus;

  ProfileState copyWith({
    String? name,
    String? email,
    String? imageUrl,
    String? pickedPhotoPath,
    bool clearPickedPhoto = false,
    bool? isLoading,
    bool? hasLoadError,
    bool? isSaving,
    ProfileSaveStatus? saveStatus,
  }) {
    return ProfileState(
      name: name ?? this.name,
      email: email ?? this.email,
      imageUrl: imageUrl ?? this.imageUrl,
      pickedPhotoPath: clearPickedPhoto
          ? null
          : pickedPhotoPath ?? this.pickedPhotoPath,
      isLoading: isLoading ?? this.isLoading,
      hasLoadError: hasLoadError ?? this.hasLoadError,
      isSaving: isSaving ?? this.isSaving,
      saveStatus: saveStatus ?? this.saveStatus,
    );
  }

  @override
  List<Object?> get props => [
    name,
    email,
    imageUrl,
    pickedPhotoPath,
    isLoading,
    hasLoadError,
    isSaving,
    saveStatus,
  ];
}
