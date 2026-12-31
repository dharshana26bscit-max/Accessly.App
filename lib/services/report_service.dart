import 'package:cloud_firestore/cloud_firestore.dart';
import '../core/models/accessibility_report.dart';

class ReportService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection('accessibility_reports');

  Stream<List<AccessibilityReport>> streamNearbyReports({String? category}) {
    Query<Map<String, dynamic>> query =
        _collection.orderBy('createdAt', descending: true).limit(30);

    if (category != null && category != 'All') {
      query = query.where('category', isEqualTo: category);
    }

    return query.snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => AccessibilityReport.fromMap(doc.id, doc.data()))
          .toList();
    });
  }

  Future<void> upvoteReport(String reportId) async {
    await _collection.doc(reportId).update({
      'upvotes': FieldValue.increment(1),
    });
  }

  Future<void> submitReport(AccessibilityReport report) async {
    await _collection.add(report.toMap());
  }
}
