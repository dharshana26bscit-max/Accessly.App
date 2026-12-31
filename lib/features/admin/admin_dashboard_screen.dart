import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class _StatCardData {
  final String label;
  final String value;
  final String delta;
  final IconData icon;

  const _StatCardData({
    required this.label,
    required this.value,
    required this.delta,
    required this.icon,
  });
}

class _CategoryStat {
  final String name;
  final int count;
  final double progress;

  const _CategoryStat({
    required this.name,
    required this.count,
    required this.progress,
  });
}

class AdminDashboardScreen extends StatelessWidget {
  final String roleLabel;

  const AdminDashboardScreen({
    super.key,
    this.roleLabel = 'Super Admin',
  });

  static const List<_StatCardData> _stats = [
    _StatCardData(
      label: 'Total Users',
      value: '1,248',
      delta: '+12%',
      icon: Icons.people_outline_rounded,
    ),
    _StatCardData(
      label: 'Active Reports',
      value: '86',
      delta: '-8%',
      icon: Icons.report_outlined,
    ),
    _StatCardData(
      label: 'Resolved Issues',
      value: '314',
      delta: '+19%',
      icon: Icons.check_circle_outline_rounded,
    ),
    _StatCardData(
      label: 'Verified Places',
      value: '191',
      delta: '+7%',
      icon: Icons.verified_outlined,
    ),
  ];

  static const List<_CategoryStat> _categoryStats = [
    _CategoryStat(name: 'Wheelchair Access', count: 42, progress: 0.84),
    _CategoryStat(name: 'Ramps', count: 38, progress: 0.76),
    _CategoryStat(name: 'Parking', count: 31, progress: 0.62),
    _CategoryStat(name: 'Footpaths', count: 29, progress: 0.58),
    _CategoryStat(name: 'Public Facilities', count: 27, progress: 0.54),
    _CategoryStat(name: 'Elevators', count: 24, progress: 0.48),
  ];

  static const List<Map<String, String>> _recentUsers = [
    {'name': 'Dharshana S.', 'role': 'Contributor', 'reports': '12 reports'},
    {'name': 'Priya K.', 'role': 'Moderator', 'reports': '8 reports'},
    {'name': 'Karthik R.', 'role': 'Volunteer', 'reports': '5 reports'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppTheme.skyTint,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              roleLabel,
              style: const TextStyle(
                color: AppTheme.primaryBlue,
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.35,
              children: _stats.map((stat) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(
                              stat.icon,
                              color: AppTheme.primaryBlue,
                              size: 22,
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.skyTint,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                stat.delta,
                                style: const TextStyle(
                                  color: AppTheme.primaryBlue,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              stat.value,
                              style: const TextStyle(
                                color: AppTheme.deepNavy,
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              stat.label,
                              style: const TextStyle(
                                color: AppTheme.mutedText,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Accessibility Statistics by Category',
                      style: TextStyle(
                        color: AppTheme.deepNavy,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ..._categoryStats.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  item.name,
                                  style: const TextStyle(
                                    color: AppTheme.deepNavy,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  '${item.count} places',
                                  style: const TextStyle(
                                    color: AppTheme.mutedText,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: LinearProgressIndicator(
                                value: item.progress,
                                minHeight: 7,
                                backgroundColor: AppTheme.skyTint,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  AppTheme.primaryBlue,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Recent Active Users',
                      style: TextStyle(
                        color: AppTheme.deepNavy,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ..._recentUsers.map(
                      (u) => ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const CircleAvatar(
                          backgroundColor: AppTheme.skyTint,
                          child: Icon(
                            Icons.person_rounded,
                            color: AppTheme.primaryBlue,
                          ),
                        ),
                        title: Text(
                          u['name']!,
                          style: const TextStyle(
                            color: AppTheme.deepNavy,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          u['role']!,
                          style: const TextStyle(
                            color: AppTheme.mutedText,
                            fontSize: 12,
                          ),
                        ),
                        trailing: Text(
                          u['reports']!,
                          style: const TextStyle(
                            color: AppTheme.primaryBlue,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
