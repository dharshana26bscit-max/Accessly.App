import 'package:cloud_firestore/cloud_firestore.dart';

class AppNotification {
  final String id;
  final String title;
  final String body;
  final String category;
  final String timeLabel;
  final bool isRead;

  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.timeLabel,
    required this.isRead,
  });

  factory AppNotification.fromMap(String id, Map<String, dynamic> map) {
    return AppNotification(
      id: id,
      title: (map['title'] ?? 'Update') as String,
      body: (map['body'] ?? '') as String,
      category: (map['category'] ?? 'INFO') as String,
      timeLabel: (map['timeLabel'] ?? 'Just now') as String,
      isRead: (map['isRead'] ?? false) as bool,
    );
  }

  static List<AppNotification> get sampleNotifications => const [
        AppNotification(
          id: 'n1',
          title: 'Report Approved',
          body: 'Your ramp issue report at Gandhipuram Bus Stand has been approved.',
          category: 'STATUS',
          timeLabel: '5m ago',
          isRead: false,
        ),
        AppNotification(
          id: 'n2',
          title: 'New Comment on Your Report',
          body: 'Priya S. commented: "Thanks for reporting this quickly!"',
          category: 'COMMUNITY',
          timeLabel: '1h ago',
          isRead: false,
        ),
        AppNotification(
          id: 'n3',
          title: 'Issue Resolved Nearby',
          body: 'Tactile footpath tiles near City General Hospital have been restored.',
          category: 'RESOLVED',
          timeLabel: 'Yesterday',
          isRead: true,
        ),
      ];
}

class NotificationService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection('notifications');

  Stream<List<AppNotification>> streamNotifications() {
    return _collection
        .orderBy('createdAt', descending: true)
        .limit(30)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => AppNotification.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> markAsRead(String id) async {
    await _collection.doc(id).update({'isRead': true});
  }
}
