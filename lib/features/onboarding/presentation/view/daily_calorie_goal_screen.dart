import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/core/utils/app_snackbar.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';
import 'package:nutrivision/generated/l10n.dart';

class DailyCalorieGoalScreen extends StatefulWidget {
  const DailyCalorieGoalScreen({super.key, this.isOnboarding = true});

  final bool isOnboarding;

  @override
  State<DailyCalorieGoalScreen> createState() => _DailyCalorieGoalScreenState();
}

class _DailyCalorieGoalScreenState extends State<DailyCalorieGoalScreen> {
  static const _minimum = 1000;
  static const _maximum = 5000;
  static const _step = 100;
  static const _quickGoals = [1500, 1800, 2000, 2500];

  int _target = 2000;
  bool _isSaving = false;
  bool _isLoadingSavedTarget = false;
  bool _hasLoadError = false;

  @override
  void initState() {
    super.initState();
    if (!widget.isOnboarding) _loadSavedTarget();
  }

  Future<void> _loadSavedTarget() async {
    setState(() {
      _isLoadingSavedTarget = true;
      _hasLoadError = false;
    });
    try {
      final userId = getIt<AuthRepository>().currentUser?.uid;
      if (userId == null) throw StateError('No signed-in user.');
      final profile = await getIt<FirestoreService>().getUserProfile(userId);
      if (!mounted) return;
      setState(() {
        _target = profile?.dailyCalorieTarget ?? 2000;
        _isLoadingSavedTarget = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoadingSavedTarget = false;
        _hasLoadError = true;
      });
    }
  }

  Future<void> _saveTarget() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);

    try {
      final userId = getIt<AuthRepository>().currentUser?.uid;
      if (userId == null) throw StateError('No signed-in user.');

      final firestore = getIt<FirestoreService>();
      if (widget.isOnboarding) {
        await firestore.completeInitialSetup(
          userId: userId,
          dailyCalorieTarget: _target,
        );
      } else {
        await firestore.updateDailyCalorieTarget(
          userId: userId,
          dailyCalorieTarget: _target,
        );
      }
      if (!mounted) return;
      if (widget.isOnboarding) {
        context.go(Routes.mainNavScreen);
      } else {
        AppSnackBar.showSuccess(context, S.of(context).calorieGoalSaved);
        context.pop(true);
      }
    } catch (_) {
      if (mounted) {
        AppSnackBar.showError(context, S.of(context).calorieGoalSaveError);
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _changeTarget(int delta) {
    setState(() {
      _target = (_target + delta).clamp(_minimum, _maximum).toInt();
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final colors = context.customAppColors;
    final formattedTarget = NumberFormat('#,###').format(_target);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        leading: IconButton(
          onPressed: widget.isOnboarding
              ? () => context.go(Routes.firstTimeDietaryPreferencesScreen)
              : () => context.pop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(
          widget.isOnboarding ? strings.getStarted : strings.calorieGoal,
        ),
        actions: widget.isOnboarding
            ? [
                Center(
                  child: Container(
                    margin: EdgeInsetsDirectional.only(end: 16.w),
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 7.h,
                    ),
                    decoration: BoxDecoration(
                      color: colors.primary100,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      strings.setupStepTwoOfTwo,
                      style: AppTextStyles.font12SemiBold.copyWith(
                        color: colors.primary700,
                      ),
                    ),
                  ),
                ),
              ]
            : null,
      ),
      body: _isLoadingSavedTarget
          ? const Center(child: CircularProgressIndicator())
          : _hasLoadError
          ? Center(
              child: Padding(
                padding: EdgeInsets.all(24.r),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      strings.calorieGoalLoadError,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.font14Regular.copyWith(
                        color: colors.muted,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    TextButton.icon(
                      onPressed: _loadSavedTarget,
                      icon: const Icon(Icons.refresh_rounded),
                      label: Text(strings.tryAgain),
                    ),
                  ],
                ),
              ),
            )
          : SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 20.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            strings.dailyCalorieGoalTitle,
                            style: AppTextStyles.font28Bold.copyWith(
                              color: colors.text,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            strings.dailyCalorieGoalSubtitle,
                            style: AppTextStyles.font16Regular.copyWith(
                              color: colors.muted,
                            ),
                          ),
                          SizedBox(height: 26.h),
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.fromLTRB(
                              18.w,
                              24.h,
                              18.w,
                              22.h,
                            ),
                            decoration: BoxDecoration(
                              color: colors.surface,
                              borderRadius: BorderRadius.circular(26.r),
                              border: Border.all(color: colors.divider),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  strings.dailyCalorieTarget,
                                  style: AppTextStyles.font16SemiBold.copyWith(
                                    color: colors.text,
                                  ),
                                ),
                                SizedBox(height: 18.h),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    _StepButton(
                                      icon: Icons.remove_rounded,
                                      onPressed: _target > _minimum
                                          ? () => _changeTarget(-_step)
                                          : null,
                                    ),
                                    SizedBox(width: 20.w),
                                    Column(
                                      children: [
                                        Text(
                                          formattedTarget,
                                          style: AppTextStyles.font32Bold
                                              .copyWith(
                                                color: colors.primary700,
                                              ),
                                        ),
                                        Text(
                                          strings.kcalPerDay,
                                          style: AppTextStyles.font14Regular
                                              .copyWith(color: colors.muted),
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 20.w),
                                    _StepButton(
                                      icon: Icons.add_rounded,
                                      onPressed: _target < _maximum
                                          ? () => _changeTarget(_step)
                                          : null,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 26.h),
                          Text(
                            strings.quickSelect,
                            style: AppTextStyles.font16SemiBold.copyWith(
                              color: colors.text,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Wrap(
                            spacing: 9.w,
                            runSpacing: 9.h,
                            children: [
                              for (final goal in _quickGoals)
                                _QuickGoalChip(
                                  label: NumberFormat('#,###').format(goal),
                                  selected: _target == goal,
                                  onTap: () => setState(() => _target = goal),
                                ),
                            ],
                          ),
                          SizedBox(height: 22.h),
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(16.r),
                            decoration: BoxDecoration(
                              color: colors.primary100.withValues(alpha: 0.6),
                              borderRadius: BorderRadius.circular(18.r),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.info_outline_rounded,
                                  color: colors.primary700,
                                  size: 21.r,
                                ),
                                SizedBox(width: 10.w),
                                Expanded(
                                  child: Text(
                                    strings.calorieGoalInfo,
                                    style: AppTextStyles.font13Regular.copyWith(
                                      color: colors.text,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 10.h),
                    child: Column(
                      children: [
                        AppButton(
                          label: widget.isOnboarding
                              ? strings.saveAndContinue
                              : strings.saveChanges,
                          isLoading: _isSaving,
                          backgroundColor: colors.primary700,
                          textColor: colors.surface,
                          borderRadius: 28,
                          height: 54,
                          onPressed: _saveTarget,
                        ),
                        if (widget.isOnboarding) ...[
                          SizedBox(height: 4.h),
                          TextButton(
                            onPressed: _isSaving
                                ? null
                                : () {
                                    setState(() => _target = 2000);
                                    _saveTarget();
                                  },
                            child: Text(
                              strings.skipForNow,
                              style: AppTextStyles.font14Medium.copyWith(
                                color: colors.muted,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    return IconButton.filledTonal(
      onPressed: onPressed,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        backgroundColor: colors.primary100,
        foregroundColor: colors.primary700,
        disabledBackgroundColor: colors.primary100.withValues(alpha: 0.45),
        disabledForegroundColor: colors.muted,
        fixedSize: Size(48.r, 48.r),
      ),
    );
  }
}

class _QuickGoalChip extends StatelessWidget {
  const _QuickGoalChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    return Material(
      color: selected ? colors.primary700 : colors.surface,
      borderRadius: BorderRadius.circular(24.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24.r),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 17.w, vertical: 11.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: selected ? colors.primary700 : colors.divider,
            ),
          ),
          child: Text(
            label,
            style: AppTextStyles.font14Medium.copyWith(
              color: selected ? colors.surface : colors.text,
            ),
          ),
        ),
      ),
    );
  }
}
