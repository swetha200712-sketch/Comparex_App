class UserProfile {
  const UserProfile({
    this.name = '',
    this.age,
    this.gender,
    this.occupation,
    this.annualIncome,
    this.state,
    this.district = '',
    this.category,
    this.familySize,
    this.landAcres,
    this.educationLevel,
  });

  final String name;
  final int? age;
  final String? gender;
  final String? occupation;
  final double? annualIncome;
  final String? state;
  final String district;
  final String? category;
  final int? familySize;
  final double? landAcres;
  final String? educationLevel;

  bool get hasBasics =>
      name.trim().isNotEmpty &&
      age != null &&
      gender != null &&
      occupation != null &&
      annualIncome != null &&
      state != null;

  UserProfile copyWith({
    String? name,
    int? age,
    String? gender,
    String? occupation,
    double? annualIncome,
    String? state,
    String? district,
    String? category,
    int? familySize,
    double? landAcres,
    String? educationLevel,
  }) {
    return UserProfile(
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      occupation: occupation ?? this.occupation,
      annualIncome: annualIncome ?? this.annualIncome,
      state: state ?? this.state,
      district: district ?? this.district,
      category: category ?? this.category,
      familySize: familySize ?? this.familySize,
      landAcres: landAcres ?? this.landAcres,
      educationLevel: educationLevel ?? this.educationLevel,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'age': age,
        'gender': gender,
        'occupation': occupation,
        'annualIncome': annualIncome,
        'state': state,
        'district': district,
        'category': category,
        'familySize': familySize,
        'landAcres': landAcres,
        'educationLevel': educationLevel,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        name: json['name'] as String? ?? '',
        age: json['age'] as int?,
        gender: json['gender'] as String?,
        occupation: json['occupation'] as String?,
        annualIncome: (json['annualIncome'] as num?)?.toDouble(),
        state: json['state'] as String?,
        district: json['district'] as String? ?? '',
        category: json['category'] as String?,
        familySize: json['familySize'] as int?,
        landAcres: (json['landAcres'] as num?)?.toDouble(),
        educationLevel: json['educationLevel'] as String?,
      );

  static const List<String> genders = ['Female', 'Male', 'Other'];

  static const List<String> occupations = [
    'Farmer',
    'Salaried',
    'Self-employed / Business',
    'Student',
    'Homemaker',
    'Daily wage / Unorganised',
    'Retired',
    'Other',
  ];

  static const List<String> states = [
    'Andhra Pradesh',
    'Assam',
    'Bihar',
    'Delhi',
    'Gujarat',
    'Karnataka',
    'Kerala',
    'Madhya Pradesh',
    'Maharashtra',
    'Odisha',
    'Punjab',
    'Rajasthan',
    'Tamil Nadu',
    'Telangana',
    'Uttar Pradesh',
    'West Bengal',
    'Other',
  ];

  static const List<String> categories = ['General', 'OBC', 'SC', 'ST', 'EWS', 'Minority'];

  static const List<String> educationLevels = ['School', 'Undergraduate', 'Postgraduate', 'Other'];
}
