import '../widgets/risk_badge.dart';

class DummyData {
  DummyData._();
  
  // Dashboard Stats
  static const Map<String, dynamic> dashboardStats = {
    'totalDetections': '127',
    'riskScore': '23%',
    'protectedDays': '45',
    'activeHours': '8.5h',
  };
  
  // Risk Overview Data
  static const List<Map<String, dynamic>> riskOverview = [
    {
      'level': RiskLevel.low,
      'count': 89,
      'percentage': 70,
      'description': 'Safe browsing activities detected',
    },
    {
      'level': RiskLevel.medium,
      'count': 28,
      'percentage': 22,
      'description': 'Potentially unsafe content blocked',
    },
    {
      'level': RiskLevel.high,
      'count': 10,
      'percentage': 8,
      'description': 'High-risk content prevented',
    },
  ];
  
  // Recent Activities
  static final List<Map<String, dynamic>> recentActivities = [
    {
      'title': 'Content Blocked',
      'description': 'Harmful website blocked on Chrome browser',
      'timestamp': DateTime.now().subtract(const Duration(minutes: 15)),
      'riskLevel': RiskLevel.high,
      'icon': 'shield_outlined',
    },
    {
      'title': 'Safe Browsing',
      'description': 'Educational content accessed safely',
      'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
      'riskLevel': RiskLevel.low,
      'icon': 'check_circle_outline',
    },
    {
      'title': 'Warning Issued',
      'description': 'Questionable content detected and flagged',
      'timestamp': DateTime.now().subtract(const Duration(hours: 5)),
      'riskLevel': RiskLevel.medium,
      'icon': 'warning_amber',
    },
    {
      'title': 'App Usage Monitored',
      'description': 'Social media usage tracked',
      'timestamp': DateTime.now().subtract(const Duration(hours: 8)),
      'riskLevel': RiskLevel.low,
      'icon': 'apps',
    },
    {
      'title': 'Content Filtered',
      'description': 'Inappropriate image filtered from search results',
      'timestamp': DateTime.now().subtract(const Duration(days: 1)),
      'riskLevel': RiskLevel.medium,
      'icon': 'filter_alt',
    },
    {
      'title': 'Safe Session',
      'description': 'All activities monitored with no issues',
      'timestamp': DateTime.now().subtract(const Duration(days: 2)),
      'riskLevel': RiskLevel.low,
      'icon': 'verified_user',
    },
  ];
  
  // Insights & Interventions
  static const List<Map<String, dynamic>> insights = [
    {
      'title': 'Great Progress!',
      'message': 'Your child has maintained safe browsing habits for the past week. Keep up the positive parenting approach!',
      'icon': 'emoji_events',
      'color': 0xFF81C784, // Success green
    },
    {
      'title': 'Recommended Action',
      'message': 'Consider having a conversation about online safety. We detected increased social media usage during late hours.',
      'icon': 'lightbulb_outline',
      'color': 0xFFFFB74D, // Warning orange
    },
    {
      'title': 'Daily Insight',
      'message': 'Screen time is 15% lower this week compared to last week. Encouraging outdoor activities is showing positive results.',
      'icon': 'trending_down',
      'color': 0xFF42A5F5, // Info blue
    },
    {
      'title': 'Wellness Tip',
      'message': 'Remember: Open communication is more effective than strict restrictions. Create a safe space for your child to discuss their online experiences.',
      'icon': 'favorite_border',
      'color': 0xFF9C88FF, // Accent purple
    },
  ];
  
  // Weekly Chart Data (for simple visualization)
  static const List<Map<String, dynamic>> weeklyData = [
    {'day': 'Mon', 'value': 12},
    {'day': 'Tue', 'value': 8},
    {'day': 'Wed', 'value': 15},
    {'day': 'Thu', 'value': 10},
    {'day': 'Fri', 'value': 18},
    {'day': 'Sat', 'value': 5},
    {'day': 'Sun', 'value': 7},
  ];
  
  // Onboarding Content
  static const List<Map<String, String>> onboardingPages = [
    {
      'title': 'Protect with Care',
      'description': 'GuardianAI helps you keep your loved ones safe online while respecting their privacy and independence.',
      'image': 'shield', // Will use icon instead
    },
    {
      'title': 'Smart Detection',
      'description': 'Our AI-powered system detects and prevents access to harmful content in real-time, giving you peace of mind.',
      'image': 'brain', // Will use icon instead
    },
    {
      'title': 'Supportive Insights',
      'description': 'Get actionable insights and recommendations to foster healthy digital habits through positive parenting.',
      'image': 'heart', // Will use icon instead
    },
  ];
  
  // User Profile (Dummy)
  static const Map<String, dynamic> userProfile = {
    'name': 'Sarah Johnson',
    'email': 'sarah.j@example.com',
    'avatarUrl': null,
    'childName': 'Emma',
    'childAge': 12,
    'planType': 'Premium',
    'memberSince': '2024-01-15',
  };
  
  // Settings Options
  static const List<Map<String, dynamic>> settingsOptions = [
    {
      'title': 'Notifications',
      'icon': 'notifications_outlined',
      'hasToggle': true,
      'value': true,
    },
    {
      'title': 'Dark Mode',
      'icon': 'dark_mode_outlined',
      'hasToggle': true,
      'value': false,
    },
    {
      'title': 'Privacy Settings',
      'icon': 'privacy_tip_outlined',
      'hasToggle': false,
    },
    {
      'title': 'Filter Sensitivity',
      'icon': 'tune',
      'hasToggle': false,
    },
    {
      'title': 'Activity Reports',
      'icon': 'assessment_outlined',
      'hasToggle': false,
    },
  ];
}
