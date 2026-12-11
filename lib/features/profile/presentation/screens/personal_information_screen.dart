//
// Personal Information — edit name and profile photo, saved to
// Firestore users/{uid} through ProfileCubit. The photo is uploaded
// to ImageBB on save; only its URL is stored in Firestore.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/common/widgets/app_text_form_field.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/core/utils/app_snackbar.dart';
import 'package:nutrivision/features/profile/presentation/cubits/profile_cubit.dart';
import 'package:nutrivision/features/profile/presentation/cubits/profile_state.dart';
import 'package:nutrivision/generated/l10n.dart';

class PersonalInformationScreen extends StatelessWidget {
  const PersonalInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProfileCubit>()..loadProfile(),
      child: const _PersonalInformationView(),
    );
  }
}

class _PersonalInformationView extends StatefulWidget {
  const _PersonalInformationView();

  @override
  State<_PersonalInformationView> createState() =>
      _PersonalInformationViewState();
}

class _PersonalInformationViewState extends State<_PersonalInformationView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  /// True once the user types in the name field, so a late Firestore
  /// load does not overwrite what they already typed.
  bool _nameEdited = false;

  @override
  void initState() {
    super.initState();
    final state = context.read<ProfileCubit>().state;
    _nameController.text = state.name;
    _emailController.text = state.email;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto(ImageSource source) async {
    final picked = await ImagePicker().pickImage(
      source: source,
      imageQuality: 85,
      maxWidth: 1024,
    );
    if (picked == null || !mounted) return;
    context.read<ProfileCubit>().setPickedPhoto(picked.path);
  }

  Future<void> _showPhotoSourceSheet() async {
    final strings = S.of(context);
    final colors = context.customAppColors;
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 4.h),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  strings.selectImageSource,
                  style: AppTextStyles.font16SemiBold.copyWith(
                    color: colors.text,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.photo_camera_outlined,
                color: colors.primary700,
              ),
              title: Text(strings.takePhoto),
              onTap: () => Navigator.of(sheetContext).pop(ImageSource.camera),
            ),
            ListTile(
              leading: Icon(
                Icons.photo_library_outlined,
                color: colors.primary700,
              ),
              title: Text(strings.chooseFromGallery),
              onTap: () =>
                  Navigator.of(sheetContext).pop(ImageSource.gallery),
            ),
            SizedBox(height: 8.h),
          ],
        ),
      ),
    );
    if (source == null || !mounted) return;
    await _pickPhoto(source);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listenWhen: (previous, current) =>
          previous.saveStatus != current.saveStatus ||
          previous.hasLoadError != current.hasLoadError ||
          (previous.isLoading && !current.isLoading),
      listener: (context, state) {
        if (!_nameEdited && _nameController.text != state.name) {
          _nameController.value = TextEditingValue(
            text: state.name,
            selection: TextSelection.collapsed(offset: state.name.length),
          );
        }
        if (_emailController.text != state.email) {
          _emailController.text = state.email;
        }

        final strings = S.of(context);
        if (state.saveStatus == ProfileSaveStatus.saved) {
          context.pop(true);
        } else if (state.saveStatus == ProfileSaveStatus.failed) {
          AppSnackBar.showError(context, strings.profileSaveError);
        } else if (state.hasLoadError) {
          AppSnackBar.showError(context, strings.profileLoadError);
        }
      },
      builder: (context, state) {
        final strings = S.of(context);
        final colors = context.customAppColors;

        return Scaffold(
          appBar: AppBar(
            leading: BackButton(onPressed: () => context.pop()),
            title: Text(strings.personalInformation),
            centerTitle: true,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 28.h),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    _ProfilePhoto(
                      imageUrl: state.imageUrl,
                      pickedPhotoPath: state.pickedPhotoPath,
                      colors: colors,
                      onTap: state.isSaving ? null : _showPhotoSourceSheet,
                    ),
                    SizedBox(height: 12.h),
                    TextButton(
                      onPressed: state.isSaving
                          ? null
                          : _showPhotoSourceSheet,
                      child: Text(
                        strings.changePhoto,
                        style: AppTextStyles.font14SemiBold.copyWith(
                          color: colors.primary700,
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    AppTextFormField(
                      label: strings.fullName,
                      hintText: strings.fullNameHint,
                      controller: _nameController,
                      prefixIcon: Icons.person_outline_rounded,
                      textInputAction: TextInputAction.done,
                      enabled: !state.isSaving,
                      onChanged: (_) => _nameEdited = true,
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? strings.validationValidName
                          : null,
                    ),
                    SizedBox(height: 16.h),
                    AppTextFormField(
                      label: strings.emailAddress,
                      controller: _emailController,
                      prefixIcon: Icons.email_outlined,
                      enabled: false,
                    ),
                    SizedBox(height: 28.h),
                    AppButton(
                      label: strings.saveChanges,
                      isLoading: state.isSaving,
                      onPressed: state.isSaving
                          ? null
                          : () {
                              if (_formKey.currentState?.validate() ??
                                  false) {
                                context.read<ProfileCubit>().save(
                                  name: _nameController.text,
                                );
                              }
                            },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ProfilePhoto extends StatelessWidget {
  const _ProfilePhoto({
    required this.imageUrl,
    required this.pickedPhotoPath,
    required this.colors,
    required this.onTap,
  });

  final String? imageUrl;
  final String? pickedPhotoPath;
  final CustomAppColors colors;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final hasPickedPhoto =
        pickedPhotoPath != null && pickedPhotoPath!.isNotEmpty;
    final hasImage = imageUrl?.trim().isNotEmpty == true;

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 104.r,
            height: 104.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.primary100,
              border: Border.all(color: colors.surface, width: 4.r),
              boxShadow: [
                BoxShadow(
                  color: colors.primary700.withValues(alpha: 0.12),
                  blurRadius: 18.r,
                  offset: Offset(0, 6.h),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: hasPickedPhoto
                ? Image.file(File(pickedPhotoPath!), fit: BoxFit.cover)
                : hasImage
                ? Image.network(
                    imageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        _placeholder(),
                  )
                : _placeholder(),
          ),
          PositionedDirectional(
            end: 0,
            bottom: 0,
            child: Container(
              width: 32.r,
              height: 32.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.primary700,
                border: Border.all(color: colors.surface, width: 2.r),
              ),
              child: Icon(
                Icons.photo_camera_rounded,
                size: 16.r,
                color: colors.surface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _placeholder() =>
      Icon(Icons.person_rounded, size: 56.r, color: colors.primary700);
}
