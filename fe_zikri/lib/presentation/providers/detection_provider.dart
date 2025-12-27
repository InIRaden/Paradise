import 'package:flutter/material.dart';
import '../../data/models/detection_model.dart';

class DetectionProvider extends ChangeNotifier {
  bool _isMonitoring = false;
  List<DetectionModel> _detections = [];
  bool _isLoading = false;

  bool get isMonitoring => _isMonitoring;
  List<DetectionModel> get detections => _detections;
  bool get isLoading => _isLoading;

  // Statistics
  int get totalDetections => _detections.length;
  int get todayDetections => _detections
      .where(
        (d) =>
            d.timestamp.day == DateTime.now().day &&
            d.timestamp.month == DateTime.now().month &&
            d.timestamp.year == DateTime.now().year,
      )
      .length;

  int get lowRiskCount =>
      _detections.where((d) => d.riskLevel == RiskLevel.low).length;
  int get mediumRiskCount =>
      _detections.where((d) => d.riskLevel == RiskLevel.medium).length;
  int get highRiskCount =>
      _detections.where((d) => d.riskLevel == RiskLevel.high).length;

  int get todayLowRisk => _detections
      .where(
        (d) =>
            d.riskLevel == RiskLevel.low &&
            d.timestamp.day == DateTime.now().day,
      )
      .length;

  int get todayMediumRisk => _detections
      .where(
        (d) =>
            d.riskLevel == RiskLevel.medium &&
            d.timestamp.day == DateTime.now().day,
      )
      .length;

  int get todayHighRisk => _detections
      .where(
        (d) =>
            d.riskLevel == RiskLevel.high &&
            d.timestamp.day == DateTime.now().day,
      )
      .length;

  // Week statistics
  List<int> get weeklyDetections {
    final now = DateTime.now();
    final List<int> counts = [];
    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final count = _detections
          .where(
            (d) =>
                d.timestamp.day == date.day &&
                d.timestamp.month == date.month &&
                d.timestamp.year == date.year,
          )
          .length;
      counts.add(count);
    }
    return counts;
  }

  // App statistics
  Map<String, int> get appDetectionCounts {
    final Map<String, int> counts = {};
    for (var detection in _detections) {
      counts[detection.appName] = (counts[detection.appName] ?? 0) + 1;
    }
    return Map.fromEntries(
      counts.entries.toList()..sort((a, b) => b.value.compareTo(a.value)),
    );
  }

  DetectionProvider() {
    _loadDemoData();
  }

  void _loadDemoData() {
    // Load demo detections for testing
    final now = DateTime.now();
    _detections = [
      DetectionModel(
        id: '1',
        userId: '1',
        appName: 'YouTube',
        appIcon: '📺',
        riskLevel: RiskLevel.medium,
        timestamp: now.subtract(const Duration(hours: 1)),
        action: DetectionAction.blocked,
        description: 'Konten video yang tidak sesuai terdeteksi',
      ),
      DetectionModel(
        id: '2',
        userId: '1',
        appName: 'Twitter',
        appIcon: '🐦',
        riskLevel: RiskLevel.low,
        timestamp: now.subtract(const Duration(hours: 3)),
        action: DetectionAction.ignored,
        description: 'Konten sosial media dengan potensi negatif ringan',
      ),
      DetectionModel(
        id: '3',
        userId: '1',
        appName: 'Instagram',
        appIcon: '📷',
        riskLevel: RiskLevel.high,
        timestamp: now.subtract(const Duration(hours: 5)),
        action: DetectionAction.blocked,
        description: 'Konten eksplisit terdeteksi',
      ),
      DetectionModel(
        id: '4',
        userId: '1',
        appName: 'TikTok',
        appIcon: '🎵',
        riskLevel: RiskLevel.medium,
        timestamp: now.subtract(const Duration(days: 1)),
        action: DetectionAction.continued,
        description: 'Video dengan konten yang kurang sesuai',
      ),
      DetectionModel(
        id: '5',
        userId: '1',
        appName: 'YouTube',
        appIcon: '📺',
        riskLevel: RiskLevel.low,
        timestamp: now.subtract(const Duration(days: 1, hours: 5)),
        action: DetectionAction.ignored,
        description: 'Konten hiburan dengan iklan yang tidak sesuai',
      ),
      DetectionModel(
        id: '6',
        userId: '1',
        appName: 'Chrome',
        appIcon: '🌐',
        riskLevel: RiskLevel.high,
        timestamp: now.subtract(const Duration(days: 2)),
        action: DetectionAction.blocked,
        description: 'Website berbahaya terdeteksi',
      ),
      DetectionModel(
        id: '7',
        userId: '1',
        appName: 'Twitter',
        appIcon: '🐦',
        riskLevel: RiskLevel.medium,
        timestamp: now.subtract(const Duration(days: 3)),
        action: DetectionAction.blocked,
        description: 'Tweet dengan konten sensitif',
      ),
      DetectionModel(
        id: '8',
        userId: '1',
        appName: 'Instagram',
        appIcon: '📷',
        riskLevel: RiskLevel.low,
        timestamp: now.subtract(const Duration(days: 4)),
        action: DetectionAction.ignored,
        description: 'Reels dengan potensi konten negatif ringan',
      ),
    ];
    notifyListeners();
  }

  Future<void> toggleMonitoring() async {
    _isMonitoring = !_isMonitoring;
    notifyListeners();
  }

  Future<void> startMonitoring() async {
    _isMonitoring = true;
    notifyListeners();
  }

  Future<void> stopMonitoring() async {
    _isMonitoring = false;
    notifyListeners();
  }

  List<DetectionModel> getFilteredDetections({
    RiskLevel? riskFilter,
    String? appFilter,
  }) {
    return _detections.where((d) {
      bool matchesRisk = riskFilter == null || d.riskLevel == riskFilter;
      bool matchesApp =
          appFilter == null ||
          appFilter.isEmpty ||
          d.appName.toLowerCase().contains(appFilter.toLowerCase());
      return matchesRisk && matchesApp;
    }).toList();
  }

  DetectionModel? getDetectionById(String id) {
    try {
      return _detections.firstWhere((d) => d.id == id);
    } catch (e) {
      return null;
    }
  }

  List<DetectionModel> getRecentDetections({int limit = 5}) {
    final sorted = List<DetectionModel>.from(_detections)
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return sorted.take(limit).toList();
  }
}
