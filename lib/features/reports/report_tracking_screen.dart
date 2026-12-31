import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class _TrackedReport {
  final String id;
  final String title;
  final String category;
  final String location;
  final String status; // Pending, Approved, In-Progress, Resolved
  final String updatedAt;

  const _TrackedReport({
    required this.id,
    required this.title,
    required this.category,
    required this.location,
    required this.status,
    required this.updatedAt,
  });
}

class ReportTrackingScreen extends StatefulWidget {
  const ReportTrackingScreen({super.key});

  @override
  State<ReportTrackingScreen> createState() => _ReportTrackingScreenState();
}

class _ReportTrackingScreenState extends State<ReportTrackingScreen> {
  static const List<String> _stages = [
    'Pending',
    'Approved',
    'In-Progress',
    'Resolved',
  ];

  static const List<_TrackedReport> _reports = [
    _TrackedReport(
      id: 'RPT-104',
      title: 'Broken curb ramp near Main Bus Stand',
      category: 'Ramps',
      location: 'Gandhipuram Bus Stand',
      status: 'Pending',
      updatedAt: 'Today, 10:15 AM',
    ),
    _TrackedReport(
      id: 'RPT-103',
      title: 'Reserved parking bay missing signage',
      category: 'Parking',
      location: 'RS Puram Plaza',
      status: 'Approved',
      updatedAt: 'Yesterday, 4:30 PM',
    ),
    _TrackedReport(
      id: 'RPT-102',
      title: 'Elevator button panel unresponsive',
      category: 'Elevators',
      location: 'Central Railway Station',
      status: 'In-Progress',
      updatedAt: '2 days ago',
    ),
    _TrackedReport(
      id: 'RPT-101',
      title: 'Tactile footpath tiles restored',
      category: 'Footpaths',
      location: 'City General Hospital',
      status: 'Resolved',
      updatedAt: '3 days ago',
    ),
  ];

  String _selectedFilter = 'All';

  Color _statusColor(String status) {
    switch (status) {
      case 'Resolved':
        return Colors.green.shade700;
      case 'In-Progress':
        return Colors.orange.shade800;
      case 'Approved':
        return AppTheme.royalBlue;
      default:
        return AppTheme.mutedText;
    }
  }

  int _stageIndex(String status) => _stages.indexOf(status).clamp(0, 3);

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedFilter == 'All'
        ? _reports
        : _reports.where((r) => r.status == _selectedFilter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Track My Reports'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            GridView.count(
              crossAxisCount: 4,
              crossAxisSpacing: 8,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 0.95,
              children: _stages.map((stage) {
                final count = _reports.where((r) => r.status == stage).length;
                final selected = _selectedFilter == stage;
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    setState(() {
                      _selectedFilter = selected ? 'All' : stage;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: selected ? AppTheme.primaryBlue : AppTheme.pureWhite,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: selected
                            ? AppTheme.primaryBlue
                            : AppTheme.subtleBorder,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$count',
                          style: TextStyle(
                            color: selected
                                ? AppTheme.pureWhite
                                : AppTheme.primaryBlue,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          stage,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: selected
                                ? AppTheme.pureWhite
                                : AppTheme.deepNavy,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),
            ...filtered.map((report) {
              final activeStage = _stageIndex(report.status);
              return Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              report.id,
                              style: const TextStyle(
                                color: AppTheme.primaryBlue,
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: _statusColor(report.status)
                                    .withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                report.status.toUpperCase(),
                                style: TextStyle(
                                  color: _statusColor(report.status),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          report.title,
                          style: const TextStyle(
                            color: AppTheme.deepNavy,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${report.location} • ${report.category} • ${report.updatedAt}',
                          style: const TextStyle(
                            color: AppTheme.mutedText,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: List.generate(_stages.length, (i) {
                            final completed = i <= activeStage;
                            return Expanded(
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      if (i > 0)
                                        Expanded(
                                          child: Container(
                                            height: 3,
                                            color: completed
                                                ? AppTheme.primaryBlue
                                                : AppTheme.subtleBorder,
                                          ),
                                        ),
                                      Container(
                                        width: 18,
                                        height: 18,
                                        decoration: BoxDecoration(
                                          color: completed
                                              ? AppTheme.primaryBlue
                                              : AppTheme.pureWhite,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: completed
                                                ? AppTheme.primaryBlue
                                                : AppTheme.subtleBorder,
                                            width: 2,
                                          ),
                                        ),
                                        child: completed
                                            ? const Icon(
                                                Icons.check_rounded,
                                                size: 11,
                                                color: AppTheme.pureWhite,
                                              )
                                            : null,
                                      ),
                                      if (i < _stages.length - 1)
                                        Expanded(
                                          child: Container(
                                            height: 3,
                                            color: i < activeStage
                                                ? AppTheme.primaryBlue
                                                : AppTheme.subtleBorder,
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    _stages[i],
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: completed
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      color: completed
                                          ? AppTheme.deepNavy
                                          : AppTheme.mutedText,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
