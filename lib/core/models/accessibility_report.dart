class AccessibilityReport {
  final String id;
  final String title;
  final String description;
  final String category;
  final String locationName;
  final String status;
  final String severity;
  final double distanceKm;
  final int upvotes;
  final DateTime createdAt;

  const AccessibilityReport({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.locationName,
    required this.status,
    required this.severity,
    required this.distanceKm,
    required this.upvotes,
    required this.createdAt,
  });

  factory AccessibilityReport.fromMap(String id, Map<String, dynamic> map) {
    return AccessibilityReport(
      id: id,
      title: (map['title'] ?? 'Untitled Issue') as String,
      description: (map['description'] ?? '') as String,
      category: (map['category'] ?? 'General') as String,
      locationName: (map['locationName'] ?? 'Nearby location') as String,
      status: (map['status'] ?? 'Open') as String,
      severity: (map['severity'] ?? 'Medium') as String,
      distanceKm: ((map['distanceKm'] ?? 0.5) as num).toDouble(),
      upvotes: ((map['upvotes'] ?? 0) as num).toInt(),
      createdAt: DateTime.tryParse((map['createdAt'] ?? '') as String) ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'locationName': locationName,
      'status': status,
      'severity': severity,
      'distanceKm': distanceKm,
      'upvotes': upvotes,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  static List<AccessibilityReport> get sampleReports => [
        AccessibilityReport(
          id: 'sample-1',
          title: 'Broken curb ramp near Main Bus Stand',
          description:
              'Concrete edge has chipped off, making wheelchair entry difficult during peak hours.',
          category: 'Ramps',
          locationName: 'Gandhipuram Bus Stand',
          status: 'Open',
          severity: 'High',
          distanceKm: 0.4,
          upvotes: 18,
          createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        ),
        AccessibilityReport(
          id: 'sample-2',
          title: 'Elevator out of service at Platform 2',
          description:
              'The lift button panel is unresponsive; staff notified and repair requested.',
          category: 'Elevators',
          locationName: 'Central Railway Station',
          status: 'In Progress',
          severity: 'High',
          distanceKm: 1.1,
          upvotes: 24,
          createdAt: DateTime.now().subtract(const Duration(hours: 5)),
        ),
        AccessibilityReport(
          id: 'sample-3',
          title: 'Accessible parking bay blocked',
          description:
              'Reserved blue parking spot near the pharmacy entrance is frequently obstructed.',
          category: 'Parking',
          locationName: 'RS Puram Market',
          status: 'Open',
          severity: 'Medium',
          distanceKm: 1.6,
          upvotes: 9,
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
        AccessibilityReport(
          id: 'sample-4',
          title: 'Tactile footpath tiles restored',
          description:
              'New guiding tiles have been installed along the entire hospital approach road.',
          category: 'Footpaths',
          locationName: 'City General Hospital',
          status: 'Resolved',
          severity: 'Low',
          distanceKm: 2.3,
          upvotes: 31,
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
        ),
      ];
}
