import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/detection_model.dart';
import '../../providers/detection_provider.dart';

class ParentalHistoryScreen extends StatefulWidget {
  const ParentalHistoryScreen({super.key});

  @override
  State<ParentalHistoryScreen> createState() => _ParentalHistoryScreenState();
}

class _ParentalHistoryScreenState extends State<ParentalHistoryScreen> {
  String _selectedFilter = 'all';
  String _searchQuery = '';
  DateTime? _startDate;
  DateTime? _endDate;

  final List<Map<String, dynamic>> _filterOptions = [
    {'value': 'all', 'label': 'Semua', 'icon': Icons.all_inclusive},
    {'value': 'high', 'label': 'High Risk', 'icon': Icons.dangerous},
    {'value': 'medium', 'label': 'Medium Risk', 'icon': Icons.warning},
    {'value': 'low', 'label': 'Low Risk', 'icon': Icons.check_circle},
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final detectionProvider = context.watch<DetectionProvider>();

    List<DetectionModel> filteredDetections = _getFilteredDetections(
      detectionProvider,
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('History Lengkap'),
        actions: [
          IconButton(
            icon: const Icon(Icons.date_range_outlined),
            onPressed: () => _showDateRangePicker(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search and Filters
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? AppColors.cardDark : AppColors.cardLight,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                // Search Bar
                TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Cari aplikasi...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: isDark
                        ? AppColors.surfaceDark
                        : AppColors.surfaceLight,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Date Range Info
                if (_startDate != null && _endDate != null)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color:
                          (isDark
                                  ? AppColors.primaryDark
                                  : AppColors.primaryLight)
                              .withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.date_range,
                          size: 16,
                          color: isDark
                              ? AppColors.primaryDark
                              : AppColors.primaryLight,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${_formatDate(_startDate!)} - ${_formatDate(_endDate!)}',
                            style: TextStyle(
                              color: isDark
                                  ? AppColors.primaryDark
                                  : AppColors.primaryLight,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => setState(() {
                            _startDate = null;
                            _endDate = null;
                          }),
                          child: Icon(
                            Icons.close,
                            size: 18,
                            color: isDark
                                ? AppColors.primaryDark
                                : AppColors.primaryLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (_startDate != null && _endDate != null)
                  const SizedBox(height: 12),

                // Filter Chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _filterOptions.map((filter) {
                      final isSelected = _selectedFilter == filter['value'];
                      Color chipColor = isDark
                          ? AppColors.primaryDark
                          : AppColors.primaryLight;

                      if (filter['value'] == 'high')
                        chipColor = AppColors.highRisk;
                      if (filter['value'] == 'medium')
                        chipColor = AppColors.mediumRisk;
                      if (filter['value'] == 'low')
                        chipColor = AppColors.lowRisk;

                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                filter['icon'],
                                size: 16,
                                color: isSelected ? Colors.white : chipColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                filter['label'],
                                style: TextStyle(
                                  color: isSelected ? Colors.white : null,
                                ),
                              ),
                            ],
                          ),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() => _selectedFilter = filter['value']);
                          },
                          backgroundColor: chipColor.withValues(alpha: 0.1),
                          selectedColor: chipColor,
                          checkmarkColor: Colors.white,
                          showCheckmark: false,
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),

          // Stats Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${filteredDetections.length} deteksi ditemukan',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                TextButton.icon(
                  onPressed: () => _showExportOptions(context),
                  icon: const Icon(Icons.download_outlined, size: 18),
                  label: const Text('Export'),
                ),
              ],
            ),
          ),

          // Detection List
          Expanded(
            child: filteredDetections.isEmpty
                ? _buildEmptyState(context)
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredDetections.length,
                    itemBuilder: (context, index) {
                      final detection = filteredDetections[index];
                      return _buildDetectionItem(context, detection, isDark);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  List<DetectionModel> _getFilteredDetections(DetectionProvider provider) {
    List<DetectionModel> detections = provider.detections;

    // Filter by risk level
    if (_selectedFilter != 'all') {
      RiskLevel? targetLevel;
      switch (_selectedFilter) {
        case 'high':
          targetLevel = RiskLevel.high;
          break;
        case 'medium':
          targetLevel = RiskLevel.medium;
          break;
        case 'low':
          targetLevel = RiskLevel.low;
          break;
      }
      if (targetLevel != null) {
        detections = detections
            .where((d) => d.riskLevel == targetLevel)
            .toList();
      }
    }

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      detections = detections
          .where(
            (d) =>
                d.appName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                (d.description?.toLowerCase().contains(
                      _searchQuery.toLowerCase(),
                    ) ??
                    false),
          )
          .toList();
    }

    // Filter by date range
    if (_startDate != null && _endDate != null) {
      detections = detections.where((d) {
        return d.timestamp.isAfter(
              _startDate!.subtract(const Duration(days: 1)),
            ) &&
            d.timestamp.isBefore(_endDate!.add(const Duration(days: 1)));
      }).toList();
    }

    return detections;
  }

  Widget _buildDetectionItem(
    BuildContext context,
    DetectionModel detection,
    bool isDark,
  ) {
    Color riskColor;
    switch (detection.riskLevel) {
      case RiskLevel.low:
        riskColor = AppColors.lowRisk;
        break;
      case RiskLevel.medium:
        riskColor = AppColors.mediumRisk;
        break;
      case RiskLevel.high:
        riskColor = AppColors.highRisk;
        break;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.cardLight,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.push('/history/${detection.id}'),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    // App Icon
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: riskColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          detection.appIcon,
                          style: const TextStyle(fontSize: 24),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),

                    // App Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            detection.appName,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            detection.description ?? 'Tidak ada deskripsi',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),

                    // Risk Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: riskColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            detection.riskLevel == RiskLevel.high
                                ? Icons.dangerous
                                : detection.riskLevel == RiskLevel.medium
                                ? Icons.warning
                                : Icons.check_circle,
                            size: 14,
                            color: riskColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            detection.riskLevelText,
                            style: TextStyle(
                              color: riskColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.surfaceDark
                        : AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      _buildInfoChip(
                        Icons.access_time,
                        _formatDateTime(detection.timestamp),
                        isDark,
                      ),
                      const SizedBox(width: 16),
                      _buildInfoChip(
                        detection.action == DetectionAction.blocked
                            ? Icons.block
                            : detection.action == DetectionAction.ignored
                            ? Icons.visibility_off
                            : Icons.play_arrow,
                        detection.actionText,
                        isDark,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label, bool isDark) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 14,
          color: isDark
              ? AppColors.textSecondaryDark
              : AppColors.textSecondaryLight,
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 80,
            color: Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(height: 16),
          Text(
            'Tidak ada data ditemukan',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Coba ubah filter atau kata kunci pencarian',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Future<void> _showDateRangePicker(BuildContext context) async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2024),
      lastDate: DateTime.now(),
      initialDateRange: _startDate != null && _endDate != null
          ? DateTimeRange(start: _startDate!, end: _endDate!)
          : null,
    );

    if (picked != null) {
      setState(() {
        _startDate = picked.start;
        _endDate = picked.end;
      });
    }
  }

  void _showExportOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Export Data', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 20),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.table_chart, color: Colors.green),
              ),
              title: const Text('Export ke Excel'),
              subtitle: const Text('Format .xlsx'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Fitur export akan tersedia di versi selanjutnya',
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.picture_as_pdf, color: Colors.red),
              ),
              title: const Text('Export ke PDF'),
              subtitle: const Text('Format .pdf'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Fitur export akan tersedia di versi selanjutnya',
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  String _formatDateTime(DateTime date) {
    return '${date.day}/${date.month} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}
