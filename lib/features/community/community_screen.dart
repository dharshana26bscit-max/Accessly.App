import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class _CommunityPost {
  final String id;
  final String author;
  final String tag;
  final String title;
  final String body;
  final String time;
  int helpfulCount;
  bool isHelpful;

  _CommunityPost({
    required this.id,
    required this.author,
    required this.tag,
    required this.title,
    required this.body,
    required this.time,
    this.helpfulCount = 0,
    this.isHelpful = false,
  });
}

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  final List<_CommunityPost> _posts = [
    _CommunityPost(
      id: 'p1',
      author: 'Meera K.',
      tag: 'TIP',
      title: 'Best step-free entrance at City Mall',
      body:
          'Use the West Gate next to the pharmacy—it has an automatic sliding door and direct access to the large elevator.',
      time: '2h ago',
      helpfulCount: 15,
    ),
    _CommunityPost(
      id: 'p2',
      author: 'Arjun P.',
      tag: 'SUGGESTION',
      title: 'Add audio signals at Town Hall crossing',
      body:
          'Busy junction during school hours. Adding audible pedestrian cues would greatly improve safety for visually impaired commuters.',
      time: '6h ago',
      helpfulCount: 22,
    ),
    _CommunityPost(
      id: 'p3',
      author: 'Divya S.',
      tag: 'INFO',
      title: 'Free wheelchair assistance at Central Station',
      body:
          'Staff at the main help desk near Platform 1 provide battery-cart and wheelchair support with zero prior booking.',
      time: 'Yesterday',
      helpfulCount: 31,
    ),
  ];

  void _openShareDialog() {
    final titleController = TextEditingController();
    final bodyController = TextEditingController();
    String selectedTag = 'SUGGESTION';

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.pureWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                20,
                20,
                MediaQuery.of(sheetContext).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Share with Community',
                    style: TextStyle(
                      color: AppTheme.deepNavy,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: ['SUGGESTION', 'TIP', 'INFO'].map((tag) {
                      final selected = tag == selectedTag;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          selected: selected,
                          onSelected: (_) =>
                              setSheetState(() => selectedTag = tag),
                          label: Text(tag),
                          selectedColor: AppTheme.primaryBlue,
                          backgroundColor: AppTheme.skyTint,
                          labelStyle: TextStyle(
                            color: selected
                                ? AppTheme.pureWhite
                                : AppTheme.primaryBlue,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                          showCheckmark: false,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: titleController,
                    decoration: InputDecoration(
                      labelText: 'Title',
                      hintText: 'Short summary of your tip or idea',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: bodyController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Details',
                      hintText: 'Share helpful accessibility information...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        final title = titleController.text.trim();
                        final body = bodyController.text.trim();
                        if (title.isEmpty || body.isEmpty) return;
                        setState(() {
                          _posts.insert(
                            0,
                            _CommunityPost(
                              id: DateTime.now()
                                  .millisecondsSinceEpoch
                                  .toString(),
                              author: 'You',
                              tag: selectedTag,
                              title: title,
                              body: body,
                              time: 'Just now',
                            ),
                          );
                        });
                        Navigator.of(sheetContext).pop();
                      },
                      icon: const Icon(Icons.send_rounded, size: 18),
                      label: const Text('Post to Community'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    ).whenComplete(() {
      titleController.dispose();
      bodyController.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Community'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openShareDialog,
        backgroundColor: AppTheme.primaryBlue,
        foregroundColor: AppTheme.pureWhite,
        icon: const Icon(Icons.edit_outlined),
        label: const Text('Share'),
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: _posts.length,
          itemBuilder: (context, index) {
            final post = _posts[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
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
                              post.tag,
                              style: const TextStyle(
                                color: AppTheme.primaryBlue,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          Text(
                            post.time,
                            style: const TextStyle(
                              color: AppTheme.mutedText,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        post.title,
                        style: const TextStyle(
                          color: AppTheme.deepNavy,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        post.body,
                        style: const TextStyle(
                          color: AppTheme.mutedText,
                          fontSize: 13.5,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Shared by ${post.author}',
                            style: const TextStyle(
                              color: AppTheme.deepNavy,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () {
                              setState(() {
                                post.isHelpful = !post.isHelpful;
                                post.helpfulCount += post.isHelpful ? 1 : -1;
                              });
                            },
                            icon: Icon(
                              post.isHelpful
                                  ? Icons.thumb_up_rounded
                                  : Icons.thumb_up_outlined,
                              size: 16,
                              color: AppTheme.primaryBlue,
                            ),
                            label: Text(
                              'Helpful (${post.helpfulCount})',
                              style: const TextStyle(
                                color: AppTheme.primaryBlue,
                                fontWeight: FontWeight.w700,
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
