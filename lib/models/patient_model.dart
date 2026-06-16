import 'package:flutter/material.dart';

class Patient {
  final String id;
  final String name;
  final String roomNumber;
  final String ward;
  final String medicalRecord;
  final String diagnosis;
  final List<String> dietTypes;
  final List<String> allergies;
  final List<String> medicalConditions;
  final String doctorName;
  final String admissionDate;
  final String avatarInitials;

  const Patient({
    required this.id,
    required this.name,
    required this.roomNumber,
    required this.ward,
    required this.medicalRecord,
    required this.diagnosis,
    required this.dietTypes,
    required this.allergies,
    required this.medicalConditions,
    required this.doctorName,
    required this.admissionDate,
    required this.avatarInitials,
  });
}

class DietType {
  final String id;
  final String name;
  final String description;
  final Color color;
  final IconData icon;

  const DietType({
    required this.id,
    required this.name,
    required this.description,
    required this.color,
    required this.icon,
  });
}

class Allergen {
  final String id;
  final String name;
  final String icon;

  const Allergen({
    required this.id,
    required this.name,
    required this.icon,
  });
}
