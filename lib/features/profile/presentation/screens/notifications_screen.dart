import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/core/utils/app_snackbar.dart';
import 'package:nutrivision/generated/l10n.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late final FirestoreService _firestore;
  String? _userId;
  bool _isLoading = true;
  bool _hasLoadError = false;
  bool _mealReminders = true;
  bool _waterReminders = true;
  bool _weeklySummary = true;

  @override
  void initState() {
    super.initState();
    _firestore = getIt<FirestoreService>();
    _userId = getIt<FirebaseAuthService>().currentUser?.uid;
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final userId = _userId;
    if (userId == null) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _hasLoadError = true;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _hasLoadError = false;
    });

    try {
      final settings = await _firestore.getNotificationSettings(userId);
      if (!mounted) return;
      setState(() {
        _mealReminders = settings['mealReminders'] ?? true;
        _waterReminders = settings['waterReminders'] ?? true;
        _weeklySummary = settings['weeklySummary'] ?? true;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _hasLoadError = true;
      });
    }
  }

  Future<void> _saveSettings() async {
    final userId = _userId;
    if (userId == null) return;

    try {
      await _firestore.saveNotificationSettings(
        userId: userId,
        settings: {
          'mealReminders': _mealReminders,
          'waterReminders': _waterReminders,
          'weeklySummary': _weeklySummary,
        },
      );
    } catch (_) {
      if (mounted) {
        AppSnackBar.showError(context, S.of(context).somethingWentWrong);
      }
    }
  }

  void _toggleMealReminders(bool value) {
    setState(() => _mealReminders = value);
    _saveSettings();
  }

  void _toggleWaterReminders(bool value) {
    setState(() => _waterReminders = value);
    _saveSettings();
  }

  void _toggleWeeklySummary(bool value) {
    setState(() => _weeklySummary = value);
    _saveSettings();
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final colors = context.customAppColors;

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text(strings.notifications),
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _hasLoadError
            ? Center(
                child: Padding(
                  padding: EdgeInsets.all(28.r),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.cloud_off_rounded,
                        size: 36.r,
                        color: colors.muted,
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        strings.somethingWentWrong,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 10.h),
                      TextButton.icon(
                        onPressed: _loadSettings,
                        icon: const Icon(Icons.refresh_rounded),
                        label: Text(strings.tryAgain),
                      ),
                    ],
                  ),
                ),
              )
            : SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
                child: Container(
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: colors.border.withValues(alpha: 0.5),
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      SwitchListTile(
                        value: _mealReminders,
                        onChanged: _toggleMealReminders,
                        title: Text(strings.notificationMealReminders),
                        subtitle: Text(
                          strings.notificationMealRemindersSubtitle,
                        ),
                      ),
                      Divider(height: 1, color: colors.divider),
                      SwitchListTile(
                        value: _waterReminders,
                        onChanged: _toggleWaterReminders,
                        title: Text(strings.notificationWaterReminders),
                        subtitle: Text(
                          strings.notificationWaterRemindersSubtitle,
                        ),
                      ),
                      Divider(height: 1, color: colors.divider),
                      SwitchListTile(
                        value: _weeklySummary,
                        onChanged: _toggleWeeklySummary,
                        title: Text(strings.notificationWeeklySummary),
                        subtitle: Text(
                          strings.notificationWeeklySummarySubtitle,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
