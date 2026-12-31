import 'package:flutter/material.dart';
import '../../core/models/accessibility_category.dart';
import '../../core/models/accessibility_report.dart';
import '../../core/theme/app_theme.dart';
import '../../services/report_service.dart';

class SubmitReportScreen extends StatefulWidget {
  const SubmitReportScreen({super.key});

  @override
  State<SubmitReportScreen> createState() => _SubmitReportScreenState();
}

class _SubmitReportScreenState extends State<SubmitReportScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _reportService = ReportService();

  String _selectedCategory = AccessibilityCategory.defaults.first.label;
  String _selectedSeverity = 'Medium';
  bool _isSubmitting = false;
  final List<String> _attachedPhotos = [];

  static const List<String> _severities = ['Low', 'Medium', 'High'];

  @override
  void dispose() {
    _titleController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _addPhotoPlaceholder() {
    if (_attachedPhotos.length >= 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You can attach up to 3 photos per report.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    setState(() {
      _attachedPhotos.add('Issue Photo ${_attachedPhotos.length + 1}');
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);
    final report = AccessibilityReport(
      id: '',
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      category: _selectedCategory,
      locationName: _locationController.text.trim(),
      status: 'Open',
      severity: _selectedSeverity,
      distanceKm: 0.2,
      upvotes: 0,
      createdAt: DateTime.now(),
    );

    try {
      await _reportService.submitReport(report);
    } catch (_) {
      // Allow smooth offline/unconfigured demo flow.
    }

    if (!mounted) return;
    setState(() => _isSubmitting = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Accessibility issue submitted. Thank you!'),
        backgroundColor: AppTheme.primaryBlue,
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.of(context).pop(true);
  }

  InputDecoration _decoration({
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon, color: AppTheme.primaryBlue),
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
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppTheme.primaryBlue, width: 1.8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Report an Issue'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: _titleController,
                  textInputAction: TextInputAction.next,
                  decoration: _decoration(
                    label: 'Issue Title',
                    hint: 'e.g., Broken ramp at entrance',
                    icon: Icons.report_problem_outlined,
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Please enter an issue title'
                      : null,
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: _selectedCategory,
                  decoration: _decoration(
                    label: 'Category',
                    hint: 'Select category',
                    icon: Icons.category_outlined,
                  ),
                  items: AccessibilityCategory.defaults
                      .map(
                        (cat) => DropdownMenuItem(
                          value: cat.label,
                          child: Text(cat.label),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedCategory = value);
                    }
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _locationController,
                  textInputAction: TextInputAction.next,
                  decoration: _decoration(
                    label: 'Location Name',
                    hint: 'e.g., Central Bus Stand Gate 2',
                    icon: Icons.location_on_outlined,
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Please enter a location'
                      : null,
                ),
                const SizedBox(height: 14),
                const Text(
                  'Severity Level',
                  style: TextStyle(
                    color: AppTheme.deepNavy,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: _severities.map((level) {
                    final selected = level == _selectedSeverity;
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: level == _severities.last ? 0 : 8,
                        ),
                        child: ChoiceChip(
                          selected: selected,
                          onSelected: (_) =>
                              setState(() => _selectedSeverity = level),
                          label: Center(child: Text(level)),
                          selectedColor: AppTheme.primaryBlue,
                          backgroundColor: AppTheme.pureWhite,
                          labelStyle: TextStyle(
                            color: selected
                                ? AppTheme.pureWhite
                                : AppTheme.deepNavy,
                            fontWeight: FontWeight.w600,
                          ),
                          side: BorderSide(
                            color: selected
                                ? AppTheme.primaryBlue
                                : AppTheme.subtleBorder,
                          ),
                          showCheckmark: false,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 4,
                  decoration: _decoration(
                    label: 'Description',
                    hint: 'Describe the barrier and how it affects access...',
                    icon: Icons.notes_rounded,
                  ),
                  validator: (v) => (v == null || v.trim().length < 10)
                      ? 'Please add a brief description (10+ characters)'
                      : null,
                ),
                const SizedBox(height: 18),
                const Text(
                  'Photos (Optional)',
                  style: TextStyle(
                    color: AppTheme.deepNavy,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    ..._attachedPhotos.asMap().entries.map(
                          (entry) => Container(
                            width: 96,
                            height: 96,
                            decoration: BoxDecoration(
                              color: AppTheme.skyTint,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: AppTheme.subtleBorder),
                            ),
                            child: Stack(
                              children: [
                                Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.image_rounded,
                                        color: AppTheme.primaryBlue,
                                        size: 28,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Photo ${entry.key + 1}',
                                        style: const TextStyle(
                                          color: AppTheme.deepNavy,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  top: 4,
                                  right: 4,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _attachedPhotos.removeAt(entry.key);
                                      });
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(2),
                                      decoration: const BoxDecoration(
                                        color: AppTheme.deepNavy,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.close_rounded,
                                        color: AppTheme.pureWhite,
                                        size: 14,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    InkWell(
                      onTap: _addPhotoPlaceholder,
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          color: AppTheme.pureWhite,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: AppTheme.primaryBlue,
                            width: 1.5,
                          ),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add_a_photo_outlined,
                              color: AppTheme.primaryBlue,
                              size: 26,
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Add Photo',
                              style: TextStyle(
                                color: AppTheme.primaryBlue,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _isSubmitting ? null : _submit,
                    icon: _isSubmitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppTheme.pureWhite,
                              ),
                            ),
                          )
                        : const Icon(Icons.send_rounded, size: 18),
                    label: Text(
                      _isSubmitting ? 'Submitting...' : 'Submit Report',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
