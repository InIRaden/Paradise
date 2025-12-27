enum RiskLevel { low, medium, high }

enum DetectionAction { blocked, ignored, continued }

class DetectionModel {
  final String id;
  final String userId;
  final String appName;
  final String appIcon;
  final RiskLevel riskLevel;
  final DateTime timestamp;
  final DetectionAction action;
  final String? screenshotUrl;
  final int? duration; // in seconds
  final String? cbtIntervention;
  final String? description;

  DetectionModel({
    required this.id,
    required this.userId,
    required this.appName,
    required this.appIcon,
    required this.riskLevel,
    required this.timestamp,
    required this.action,
    this.screenshotUrl,
    this.duration,
    this.cbtIntervention,
    this.description,
  });

  factory DetectionModel.fromJson(Map<String, dynamic> json) {
    return DetectionModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      appName: json['appName'] ?? '',
      appIcon: json['appIcon'] ?? '',
      riskLevel: RiskLevel.values.firstWhere(
        (e) => e.name == json['riskLevel'],
        orElse: () => RiskLevel.low,
      ),
      timestamp: DateTime.parse(
        json['timestamp'] ?? DateTime.now().toIso8601String(),
      ),
      action: DetectionAction.values.firstWhere(
        (e) => e.name == json['action'],
        orElse: () => DetectionAction.blocked,
      ),
      screenshotUrl: json['screenshotUrl'],
      duration: json['duration'],
      cbtIntervention: json['cbtIntervention'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'appName': appName,
      'appIcon': appIcon,
      'riskLevel': riskLevel.name,
      'timestamp': timestamp.toIso8601String(),
      'action': action.name,
      'screenshotUrl': screenshotUrl,
      'duration': duration,
      'cbtIntervention': cbtIntervention,
      'description': description,
    };
  }

  String get riskLevelText {
    switch (riskLevel) {
      case RiskLevel.low:
        return 'Low Risk';
      case RiskLevel.medium:
        return 'Medium Risk';
      case RiskLevel.high:
        return 'High Risk';
    }
  }

  String get actionText {
    switch (action) {
      case DetectionAction.blocked:
        return 'Diblokir';
      case DetectionAction.ignored:
        return 'Diabaikan';
      case DetectionAction.continued:
        return 'Dilanjutkan';
    }
  }
}
