import 'package:flutter/material.dart';

enum MealSchedule { breakfast, lunch, dinner, snack }

extension MealScheduleExtension on MealSchedule {
  String get label {
    switch (this) {
      case MealSchedule.breakfast:
        return 'Sarapan';
      case MealSchedule.lunch:
        return 'Makan Siang';
      case MealSchedule.dinner:
        return 'Makan Malam';
      case MealSchedule.snack:
        return 'Snack';
    }
  }

  String get timeRange {
    switch (this) {
      case MealSchedule.breakfast:
        return '06:30 – 08:00';
      case MealSchedule.lunch:
        return '11:30 – 13:00';
      case MealSchedule.dinner:
        return '17:30 – 19:00';
      case MealSchedule.snack:
        return '09:30 – 10:30';
    }
  }

  IconData get icon {
    switch (this) {
      case MealSchedule.breakfast:
        return Icons.wb_sunny_outlined;
      case MealSchedule.lunch:
        return Icons.light_mode_outlined;
      case MealSchedule.dinner:
        return Icons.nights_stay_outlined;
      case MealSchedule.snack:
        return Icons.cookie_outlined;
    }
  }

  Color get color {
    switch (this) {
      case MealSchedule.breakfast:
        return const Color(0xFFF6AD55);
      case MealSchedule.lunch:
        return const Color(0xFF14A085);
      case MealSchedule.dinner:
        return const Color(0xFF1D5FA8);
      case MealSchedule.snack:
        return const Color(0xFF805AD5);
    }
  }
}

class MenuItem {
  final String id;
  final String name;
  final String description;
  final double calories;
  final double protein;
  final double carbohydrate;
  final double fat;
  final List<String> dietCategories;
  final List<String> allergens;
  final List<MealSchedule> availableFor;
  final String category;
  final String imagePath;

  const MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.calories,
    required this.protein,
    required this.carbohydrate,
    required this.fat,
    required this.dietCategories,
    required this.allergens,
    required this.availableFor,
    required this.category,
    required this.imagePath,
  });

  bool isSafeFor(List<String> patientAllergies, List<String> patientDiets) {
    // Check allergens
    for (final allergen in allergens) {
      if (patientAllergies.contains(allergen)) return false;
    }
    // Check diet compatibility
    if (patientDiets.isEmpty) return true;
    for (final diet in patientDiets) {
      if (dietCategories.contains(diet) || dietCategories.contains('Umum')) {
        return true;
      }
    }
    return false;
  }
}
