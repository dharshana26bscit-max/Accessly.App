import 'package:flutter/material.dart';
import '../../core/models/accessibility_report.dart';
import '../../core/theme/app_theme.dart';
import '../../services/report_service.dart';
import 'submit_report_screen.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  final _reportService = ReportService();
  String _selectedStatus = 'All';

  static const List<String> _statuses = [
    'All',
    'Open',
    'In Progress',
    'Resolved',
  ];

  Color _statusColor(String status) {
    switch (status) {
      case 'Resolved':
        return Colors.green.shade700;
      case 'In Progress':
        return Colors.orange.shade800;
      default:
        return AppTheme.primaryBlue;
    }
  }

  Color _statusBg(String status) {
    switch (status) {
      case 'Resolved':
        return Colors.green.shade50;
      case 'In Progress':
        return Colors.orange.shade50;
      default:
        return AppTheme.skyTint;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nearby Reports'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const SubmitReportScreen()),
          );
        },
        backgroundColor: AppTheme.primaryBlue,
        foregroundColor: AppTheme.pureWhite,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Report Issue'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 52,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                itemCount: _statuses.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final status = _statuses[index];
                  final selected = status == _selectedStatus;
                  return ChoiceChip(
                    selected: selected,
                    onSelected: (_) =>
                        setState(() => _selectedStatus = status),
                    label: Text(status),
                    selectedColor: AppTheme.primaryBlue,
                    backgroundColor: AppTheme.pureWhite,
                    labelStyle: TextStyle(
                      color: selected ? AppTheme.pureWhite : AppTheme.deepNavy,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    side: BorderSide(
                      color: selected
                          ? AppTheme.primaryBlue
                          : AppTheme.subtleBorder,
                    ),
                    showCheckmark: false,
                  );
                },
              ),
            ),
            Expanded(
              child: StreamBuilder<List<AccessibilityReport>>(
                stream: _reportService.streamNearbyReports(),
                builder: (context, snapshot) {
                  final usingFallback =
                      snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty;
                  final allReports = usingFallback
                      ? AccessibilityReport.sampleReports
                      : snapshot.data!;

                  final reports = _selectedStatus == 'All'
                      ? allReports
                      : allReports
                          .where((r) => r.status == _selectedStatus)
                          .toList();

                  return ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      if (usingFallback)
                        Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.skyTint,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppTheme.subtleBorder),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.cloud_queue_rounded,
                                color: AppTheme.primaryBlue,
                                size: 20,
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Showing community sample reports until Firebase Firestore is connected.',
                                  style: TextStyle(
                                    color: AppTheme.deepNavy,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (reports.isEmpty)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 48),
                          child: Center(
                            child: Text(
                              'No reports match this status filter.',
                              style: TextStyle(color: AppTheme.mutedText),
                            ),
                          ),
                        )
                      else
                        ...reports.map(
                          (report) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Card(
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: _statusBg(report.status),
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: Text(
                                            report.status.toUpperCase(),
                                            style: TextStyle(
                                              color:
                                                  _statusColor(report.status),
                                              fontSize: 10.5,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          '${report.distanceKm.toStringAsFixed(1)} km away',
                                          style: const TextStyle(
                                            color: AppTheme.mutedText,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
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
                                      report.description,
                                      style: const TextStyle(
                                        color: AppTheme.mutedText,
                                        fontSize: 13,
                                        height: 1.4,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.location_on_outlined,
                                          size: 16,
                                          color: AppTheme.primaryBlue,
                                        ),
                                        const SizedBox(width: 4),
                                        Expanded(
                                          child: Text(
                                            '${report.locationName} • ${report.category}',
                                            style: const TextStyle(
                                              color: AppTheme.deepNavy,
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                        const Icon(
                                          Icons.thumb_up_outlined,
                                          size: 16,
                                          color: AppTheme.primaryBlue,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${report.upvotes}',
                                          style: const TextStyle(
                                            color: AppTheme.primaryBlue,
                                            fontWeight: FontWeight.w700,
                                            fontSize: 12.5,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
