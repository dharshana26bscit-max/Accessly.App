import 'package:flutter/material.dart';
import '../../core/models/accessibility_report.dart';
import '../../core/theme/app_theme.dart';

class _MapMarkerPoint {
  final AccessibilityReport report;
  final Offset normalizedPosition; // 0..1 within map canvas

  const _MapMarkerPoint({
    required this.report,
    required this.normalizedPosition,
  });
}

class ReportsMapScreen extends StatefulWidget {
  const ReportsMapScreen({super.key});

  @override
  State<ReportsMapScreen> createState() => _ReportsMapScreenState();
}

class _ReportsMapScreenState extends State<ReportsMapScreen> {
  final TransformationController _transformController =
      TransformationController();
  late final List<_MapMarkerPoint> _markers;
  _MapMarkerPoint? _selected;

  @override
  void initState() {
    super.initState();
    final reports = AccessibilityReport.sampleReports;
    const positions = [
      Offset(0.28, 0.34),
      Offset(0.68, 0.28),
      Offset(0.45, 0.62),
      Offset(0.75, 0.68),
    ];
    _markers = List.generate(reports.length, (i) {
      return _MapMarkerPoint(
        report: reports[i],
        normalizedPosition: positions[i % positions.length],
      );
    });
    _selected = _markers.isNotEmpty ? _markers.first : null;
  }

  @override
  void dispose() {
    _transformController.dispose();
    super.dispose();
  }

  Color _markerColor(String status) {
    switch (status) {
      case 'Resolved':
        return Colors.green.shade600;
      case 'In Progress':
        return Colors.orange.shade700;
      default:
        return AppTheme.primaryBlue;
    }
  }

  void _resetView() {
    _transformController.value = Matrix4.identity();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accessibility Map'),
        actions: [
          IconButton(
            tooltip: 'Reset map view',
            onPressed: _resetView,
            icon: const Icon(Icons.center_focus_strong_rounded),
          ),
        ],
      ),
      body: Stack(
        children: [
          InteractiveViewer(
            transformationController: _transformController,
            minScale: 1.0,
            maxScale: 3.0,
            boundaryMargin: const EdgeInsets.all(80),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final height = constraints.maxHeight;
                return SizedBox(
                  width: width,
                  height: height,
                  child: Stack(
                    children: [
                      CustomPaint(
                        size: Size(width, height),
                        painter: _MapGridPainter(),
                      ),
                      ..._markers.map((marker) {
                        final isSelected =
                            _selected?.report.id == marker.report.id;
                        final color = _markerColor(marker.report.status);
                        return Positioned(
                          left: marker.normalizedPosition.dx * width - 22,
                          top: marker.normalizedPosition.dy * height - 40,
                          child: GestureDetector(
                            onTap: () => setState(() => _selected = marker),
                            child: AnimatedScale(
                              scale: isSelected ? 1.2 : 1.0,
                              duration: const Duration(milliseconds: 200),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: color,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppTheme.pureWhite,
                                        width: 2.5,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: color.withValues(alpha: 0.35),
                                          blurRadius: 10,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.accessible_rounded,
                                      color: AppTheme.pureWhite,
                                      size: 20,
                                    ),
                                  ),
                                  Container(
                                    width: 6,
                                    height: 6,
                                    margin: const EdgeInsets.only(top: 2),
                                    decoration: BoxDecoration(
                                      color: color.withValues(alpha: 0.6),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                );
              },
            ),
          ),
          Positioned(
            top: 12,
            left: 12,
            right: 12,
            child: Card(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _LegendDot(
                      color: AppTheme.primaryBlue,
                      label: 'Open',
                    ),
                    _LegendDot(
                      color: Colors.orange.shade700,
                      label: 'In Progress',
                    ),
                    _LegendDot(
                      color: Colors.green.shade600,
                      label: 'Resolved',
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (_selected != null)
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.skyTint,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              _selected!.report.category.toUpperCase(),
                              style: const TextStyle(
                                color: AppTheme.primaryBlue,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          Text(
                            '${_selected!.report.distanceKm.toStringAsFixed(1)} km away',
                            style: const TextStyle(
                              color: AppTheme.mutedText,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _selected!.report.title,
                        style: const TextStyle(
                          color: AppTheme.deepNavy,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _selected!.report.locationName,
                        style: const TextStyle(
                          color: AppTheme.mutedText,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.deepNavy,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()..color = const Color(0xFFEFF5FC);
    canvas.drawRect(Offset.zero & size, bgPaint);

    final roadPaint = Paint()
      ..color = AppTheme.pureWhite
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke;

    final minorRoadPaint = Paint()
      ..color = const Color(0xFFDDE8F6)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    for (double y = 40; y < size.height; y += 64) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), minorRoadPaint);
    }
    for (double x = 40; x < size.width; x += 64) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), minorRoadPaint);
    }

    canvas.drawLine(
      Offset(0, size.height * 0.35),
      Offset(size.width, size.height * 0.32),
      roadPaint,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.65),
      Offset(size.width, size.height * 0.7),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.32, 0),
      Offset(size.width * 0.38, size.height),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.72, 0),
      Offset(size.width * 0.68, size.height),
      roadPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
