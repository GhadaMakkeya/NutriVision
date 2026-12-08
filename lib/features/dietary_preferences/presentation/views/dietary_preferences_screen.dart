import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/common/widgets/app_button.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/dietary_preferences/data/models/dietary_preferences.dart';
import 'package:nutrivision/features/dietary_preferences/data/repos/dietary_preferences_store.dart';
import 'package:nutrivision/generated/l10n.dart';

class DietaryPreferencesScreen extends StatefulWidget {
  const DietaryPreferencesScreen({super.key});

  @override
  State<DietaryPreferencesScreen> createState() =>
      _DietaryPreferencesScreenState();
}

class _DietaryPreferencesScreenState extends State<DietaryPreferencesScreen> {
  static const _dietaryOptions = [
    ('vegetarian', Icons.eco_outlined),
    ('vegan', Icons.spa_outlined),
    ('gluten_free', Icons.grass_outlined),
    ('lactose_free', Icons.no_food_outlined),
    ('low_sugar', Icons.view_in_ar_outlined),
    ('low_sodium', Icons.soup_kitchen_outlined),
    ('high_protein', Icons.fitness_center_outlined),
    ('keto', Icons.egg_alt_outlined),
  ];

  static const _allergyOptions = [
    'peanuts',
    'milk',
    'eggs',
    'tree_nuts',
    'soy',
    'other',
  ];

  final Set<String> _dietary = {};
  final Set<String> _allergies = {};
  final TextEditingController _otherAllergyController = TextEditingController();
  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  @override
  void dispose() {
    _otherAllergyController.dispose();
    super.dispose();
  }

  Future<void> _loadPreferences() async {
    late final DietaryPreferences saved;
    try {
      saved = await getIt<DietaryPreferencesStore>().load();
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
      return;
    }
    if (!mounted) return;
    setState(() {
      _dietary
        ..clear()
        ..addAll(saved.dietary);
      _allergies
        ..clear()
        ..addAll(saved.allergies);
      _otherAllergyController.text = saved.otherAllergy;
      _loading = false;
    });
  }

  void _toggleDiet(String value) {
    setState(() {
      if (_dietary.contains(value)) {
        _dietary.remove(value);
      } else {
        if (value == 'vegetarian') _dietary.remove('vegan');
        if (value == 'vegan') _dietary.remove('vegetarian');
        _dietary.add(value);
      }
    });
  }

  void _toggleAllergy(String value) {
    setState(() {
      if (!_allergies.add(value)) _allergies.remove(value);
    });
  }

  Future<void> _save() async {
    final strings = S.of(context);
    if (_allergies.contains('other') &&
        _otherAllergyController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(strings.otherAllergyRequired)));
      return;
    }

    setState(() => _saving = true);
    try {
      await getIt<DietaryPreferencesStore>().save(
        DietaryPreferences(
          dietary: _dietary.toList(growable: false),
          allergies: _allergies.toList(growable: false),
          otherAllergy: _otherAllergyController.text.trim(),
        ),
      );
      if (!mounted) return;
      context.pop(true);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(strings.preferencesSaveError)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  String _dietLabel(S strings, String key) => switch (key) {
    'vegetarian' => strings.vegetarianDiet,
    'vegan' => strings.veganDiet,
    'gluten_free' => strings.glutenFreeDiet,
    'lactose_free' => strings.lactoseFreeDiet,
    'low_sugar' => strings.lowSugarDiet,
    'low_sodium' => strings.lowSodiumDiet,
    'high_protein' => strings.highProteinDiet,
    'keto' => strings.ketoDiet,
    _ => key,
  };

  String _allergyLabel(S strings, String key) => switch (key) {
    'peanuts' => strings.allergyPeanuts,
    'milk' => strings.allergyMilk,
    'eggs' => strings.allergyEggs,
    'tree_nuts' => strings.allergyTreeNuts,
    'soy' => strings.allergySoy,
    'other' => strings.allergyOther,
    _ => key,
  };

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final colors = context.customAppColors;

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text(strings.dietaryPreferencesTitle),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(20.r),
                      decoration: BoxDecoration(
                        color: colors.primary100.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(22.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            strings.dietaryIntroTitle,
                            style: AppTextStyles.font20Bold.copyWith(
                              color: colors.primary800,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            strings.dietaryIntroSubtitle,
                            style: AppTextStyles.font16Regular.copyWith(
                              color: colors.muted,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            strings.dietaryPreferencesTitle,
                            style: AppTextStyles.font18Bold.copyWith(
                              color: colors.text,
                            ),
                          ),
                        ),
                        Text(
                          strings.chooseAny,
                          style: AppTextStyles.font13Regular.copyWith(
                            color: colors.muted,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _dietaryOptions.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10.h,
                        crossAxisSpacing: 10.w,
                        mainAxisExtent: 66.h,
                      ),
                      itemBuilder: (context, index) {
                        final option = _dietaryOptions[index];
                        return _DietaryChoice(
                          label: _dietLabel(strings, option.$1),
                          icon: option.$2,
                          selected: _dietary.contains(option.$1),
                          onTap: () => _toggleDiet(option.$1),
                        );
                      },
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      strings.dietaryConflictHint,
                      style: AppTextStyles.font13Regular.copyWith(
                        color: colors.muted,
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      strings.foodAllergies,
                      style: AppTextStyles.font18Bold.copyWith(
                        color: colors.text,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Wrap(
                      spacing: 8.w,
                      runSpacing: 8.h,
                      children: [
                        for (final allergy in _allergyOptions)
                          _AllergyChoice(
                            label: _allergyLabel(strings, allergy),
                            selected: _allergies.contains(allergy),
                            onTap: () => _toggleAllergy(allergy),
                          ),
                      ],
                    ),
                    if (_allergies.contains('other')) ...[
                      SizedBox(height: 12.h),
                      TextField(
                        controller: _otherAllergyController,
                        maxLength: 100,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          hintText: strings.otherAllergyHint,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                        ),
                      ),
                    ],
                    SizedBox(height: 12.h),
                    Text(
                      strings.allergySafetyHint,
                      style: AppTextStyles.font13Regular.copyWith(
                        color: colors.muted,
                      ),
                    ),
                    SizedBox(height: 28.h),
                    AppButton(
                      label: strings.savePreferences,
                      isLoading: _saving,
                      backgroundColor: colors.primary700,
                      textColor: colors.surface,
                      borderRadius: 28,
                      height: 54,
                      onPressed: _save,
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class _DietaryChoice extends StatelessWidget {
  const _DietaryChoice({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    return Material(
      color: selected ? colors.primary100 : colors.surface,
      borderRadius: BorderRadius.circular(18.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18.r),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(
              color: selected ? colors.primary700 : colors.border,
            ),
          ),
          child: Row(
            children: [
              Icon(icon, color: colors.primary700, size: 23.r),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.font14Medium.copyWith(
                    color: colors.text,
                  ),
                ),
              ),
              Icon(
                selected
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked_rounded,
                color: selected ? colors.primary700 : colors.muted,
                size: 21.r,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AllergyChoice extends StatelessWidget {
  const _AllergyChoice({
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
      color: selected ? colors.primary100 : colors.surface,
      borderRadius: BorderRadius.circular(24.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24.r),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: selected ? colors.primary700 : colors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: AppTextStyles.font14Regular.copyWith(color: colors.text),
              ),
              SizedBox(width: 9.w),
              Icon(
                selected
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked_rounded,
                color: selected ? colors.primary700 : colors.muted,
                size: 20.r,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
