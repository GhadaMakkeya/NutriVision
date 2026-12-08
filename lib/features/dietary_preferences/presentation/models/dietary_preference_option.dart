import 'package:flutter/material.dart';
import 'package:nutrivision/generated/l10n.dart';

final class DietaryPreferenceOption {
  const DietaryPreferenceOption({required this.value, required this.icon});

  final String value;
  final IconData icon;

  String label(S strings) => switch (value) {
    'vegetarian' => strings.vegetarianDiet,
    'vegan' => strings.veganDiet,
    'gluten_free' => strings.glutenFreeDiet,
    'lactose_free' => strings.lactoseFreeDiet,
    'low_sugar' => strings.lowSugarDiet,
    'low_sodium' => strings.lowSodiumDiet,
    'high_protein' => strings.highProteinDiet,
    'keto' => strings.ketoDiet,
    _ => value,
  };

  static const values = <DietaryPreferenceOption>[
    DietaryPreferenceOption(value: 'vegetarian', icon: Icons.eco_outlined),
    DietaryPreferenceOption(value: 'vegan', icon: Icons.spa_outlined),
    DietaryPreferenceOption(value: 'gluten_free', icon: Icons.grass_outlined),
    DietaryPreferenceOption(
      value: 'lactose_free',
      icon: Icons.no_food_outlined,
    ),
    DietaryPreferenceOption(
      value: 'low_sugar',
      icon: Icons.view_in_ar_outlined,
    ),
    DietaryPreferenceOption(
      value: 'low_sodium',
      icon: Icons.soup_kitchen_outlined,
    ),
    DietaryPreferenceOption(
      value: 'high_protein',
      icon: Icons.fitness_center_outlined,
    ),
    DietaryPreferenceOption(value: 'keto', icon: Icons.egg_alt_outlined),
  ];
}

final class AllergyPreferenceOption {
  const AllergyPreferenceOption(this.value);

  final String value;

  String label(S strings) => switch (value) {
    'peanuts' => strings.allergyPeanuts,
    'milk' => strings.allergyMilk,
    'eggs' => strings.allergyEggs,
    'tree_nuts' => strings.allergyTreeNuts,
    'soy' => strings.allergySoy,
    'other' => strings.allergyOther,
    _ => value,
  };

  static const values = <AllergyPreferenceOption>[
    AllergyPreferenceOption('peanuts'),
    AllergyPreferenceOption('milk'),
    AllergyPreferenceOption('eggs'),
    AllergyPreferenceOption('tree_nuts'),
    AllergyPreferenceOption('soy'),
    AllergyPreferenceOption('other'),
  ];
}
