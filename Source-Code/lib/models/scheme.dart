import 'package:material_ui/material_ui.dart';

enum SchemeCategory {
  education,
  agriculture,
  womenWelfare,
  employment,
  health,
  housing,
  financialAssistance,
}

extension SchemeCategoryX on SchemeCategory {
  String get label => switch (this) {
        SchemeCategory.education => 'Education',
        SchemeCategory.agriculture => 'Agriculture',
        SchemeCategory.womenWelfare => 'Women Welfare',
        SchemeCategory.employment => 'Employment',
        SchemeCategory.health => 'Health',
        SchemeCategory.housing => 'Housing',
        SchemeCategory.financialAssistance => 'Financial Assistance',
      };

  IconData get icon => switch (this) {
        SchemeCategory.education => Icons.school_outlined,
        SchemeCategory.agriculture => Icons.agriculture_outlined,
        SchemeCategory.womenWelfare => Icons.female_outlined,
        SchemeCategory.employment => Icons.work_outline,
        SchemeCategory.health => Icons.health_and_safety_outlined,
        SchemeCategory.housing => Icons.home_outlined,
        SchemeCategory.financialAssistance => Icons.account_balance_wallet_outlined,
      };
}

class SchemeEligibility {
  const SchemeEligibility({
    this.minAge,
    this.maxAge,
    this.maxAnnualIncome,
    this.allowedGenders,
    this.allowedOccupations,
    this.allowedStates,
    this.requiresLand,
    this.notes,
  });

  final int? minAge;
  final int? maxAge;
  final double? maxAnnualIncome;
  final Set<String>? allowedGenders;
  final Set<String>? allowedOccupations;
  final Set<String>? allowedStates;
  final bool? requiresLand;
  final String? notes;
}

class Scheme {
  const Scheme({
    required this.id,
    required this.name,
    required this.category,
    required this.shortDescription,
    required this.purpose,
    required this.benefits,
    required this.financialAssistance,
    required this.eligibilitySummary,
    required this.criteria,
    required this.requiredDocuments,
    required this.applicationProcedure,
    required this.portalName,
    required this.keywords,
    this.isFeatured = false,
    this.isSampleData = true,
  });

  final String id;
  final String name;
  final SchemeCategory category;
  final String shortDescription;
  final String purpose;
  final String benefits;
  final String financialAssistance;
  final String eligibilitySummary;
  final SchemeEligibility criteria;
  final List<String> requiredDocuments;
  final List<String> applicationProcedure;
  final String portalName;
  final List<String> keywords;
  final bool isFeatured;
  final bool isSampleData;
}
