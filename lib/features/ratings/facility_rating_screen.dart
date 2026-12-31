import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class FacilityRatingScreen extends StatefulWidget {
  final String facilityName;

  const FacilityRatingScreen({
    super.key,
    this.facilityName = 'Central Library',
  });

  @override
  State<FacilityRatingScreen> createState() => _FacilityRatingScreenState();
}

class _FacilityRatingScreenState extends State<FacilityRatingScreen> {
  final _feedbackController = TextEditingController();
  final Map<String, int> _ratings = {
    'Wheelchair Access': 4,
    'Ramp Slope & Safety': 5,
    'Elevator Availability': 4,
    'Accessible Restrooms': 3,
    'Parking Convenience': 4,
  };

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  double get _averageRating {
    final values = _ratings.values;
    final total = values.fold<int>(0, (sum, v) => sum + v);
    return total / values.length;
  }

  void _submitRating() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Thank you! Rated ${widget.facilityName} ${_averageRating.toStringAsFixed(1)} / 5.0 stars.',
        ),
        backgroundColor: AppTheme.primaryBlue,
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final avg = _averageRating;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rate Accessibility'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryBlue, AppTheme.royalBlue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.facilityName,
                          style: const TextStyle(
                            color: AppTheme.pureWhite,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Rate each accessibility condition below',
                          style: TextStyle(
                            color: AppTheme.pureWhite.withValues(alpha: 0.9),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.pureWhite.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      children: [
                        Text(
                          avg.toStringAsFixed(1),
                          style: const TextStyle(
                            color: AppTheme.pureWhite,
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const Icon(
                          Icons.star_rounded,
                          color: Colors.amber,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            ..._ratings.entries.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            entry.key,
                            style: const TextStyle(
                              color: AppTheme.deepNavy,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: List.generate(5, (i) {
                            final star = i + 1;
                            final active = star <= entry.value;
                            return IconButton(
                              visualDensity: VisualDensity.compact,
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 32,
                                minHeight: 32,
                              ),
                              onPressed: () {
                                setState(() => _ratings[entry.key] = star);
                              },
                              icon: Icon(
                                active
                                    ? Icons.star_rounded
                                    : Icons.star_outline_rounded,
                                color: active
                                    ? Colors.amber.shade600
                                    : AppTheme.subtleBorder,
                                size: 28,
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _feedbackController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Additional Feedback (Optional)',
                hintText: 'Share tips for other visitors...',
                filled: true,
                fillColor: AppTheme.pureWhite,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: AppTheme.subtleBorder),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: AppTheme.subtleBorder),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _submitRating,
                icon: const Icon(Icons.check_circle_outline_rounded, size: 20),
                label: const Text('Submit Rating'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
