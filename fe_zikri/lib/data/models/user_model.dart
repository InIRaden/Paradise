class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String? phoneNumber;
  final String? avatarUrl;
  final DateTime joinedAt;
  final int totalDetections;
  final int activeDays;
  final bool isParentalModeEnabled;
  final String? parentPin;

  UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    this.phoneNumber,
    this.avatarUrl,
    required this.joinedAt,
    this.totalDetections = 0,
    this.activeDays = 0,
    this.isParentalModeEnabled = false,
    this.parentPin,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'],
      avatarUrl: json['avatarUrl'],
      joinedAt: DateTime.parse(
        json['joinedAt'] ?? DateTime.now().toIso8601String(),
      ),
      totalDetections: json['totalDetections'] ?? 0,
      activeDays: json['activeDays'] ?? 0,
      isParentalModeEnabled: json['isParentalModeEnabled'] ?? false,
      parentPin: json['parentPin'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'avatarUrl': avatarUrl,
      'joinedAt': joinedAt.toIso8601String(),
      'totalDetections': totalDetections,
      'activeDays': activeDays,
      'isParentalModeEnabled': isParentalModeEnabled,
      'parentPin': parentPin,
    };
  }

  UserModel copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? avatarUrl,
    DateTime? joinedAt,
    int? totalDetections,
    int? activeDays,
    bool? isParentalModeEnabled,
    String? parentPin,
  }) {
    return UserModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      joinedAt: joinedAt ?? this.joinedAt,
      totalDetections: totalDetections ?? this.totalDetections,
      activeDays: activeDays ?? this.activeDays,
      isParentalModeEnabled:
          isParentalModeEnabled ?? this.isParentalModeEnabled,
      parentPin: parentPin ?? this.parentPin,
    );
  }
}
