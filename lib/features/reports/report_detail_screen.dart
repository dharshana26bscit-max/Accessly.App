import 'package:flutter/material.dart';
import '../../core/models/accessibility_report.dart';
import '../../core/theme/app_theme.dart';

class _CommentItem {
  final String id;
  final String author;
  final String text;
  final String time;
  int likes;
  bool isLiked;
  final List<_CommentItem> replies;

  _CommentItem({
    required this.id,
    required this.author,
    required this.text,
    required this.time,
    this.likes = 0,
    this.isLiked = false,
    List<_CommentItem>? replies,
  }) : replies = replies ?? [];
}

class ReportDetailScreen extends StatefulWidget {
  final AccessibilityReport report;

  const ReportDetailScreen({
    super.key,
    required this.report,
  });

  @override
  State<ReportDetailScreen> createState() => _ReportDetailScreenState();
}

class _ReportDetailScreenState extends State<ReportDetailScreen> {
  final _commentController = TextEditingController();
  late int _reportLikes;
  bool _isReportLiked = false;
  _CommentItem? _replyingTo;

  late final List<_CommentItem> _comments = [
    _CommentItem(
      id: 'c1',
      author: 'Priya S.',
      text: 'I noticed this too yesterday. Thanks for reporting it quickly!',
      time: '1h ago',
      likes: 4,
      replies: [
        _CommentItem(
          id: 'r1',
          author: 'Karthik R.',
          text: 'Same here, hoping the ramp repair gets scheduled this week.',
          time: '40m ago',
          likes: 2,
        ),
      ],
    ),
    _CommentItem(
      id: 'c2',
      author: 'Ananya M.',
      text: 'Sharing with our local accessibility volunteer group.',
      time: '3h ago',
      likes: 6,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _reportLikes = widget.report.upvotes;
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _toggleReportLike() {
    setState(() {
      _isReportLiked = !_isReportLiked;
      _reportLikes += _isReportLiked ? 1 : -1;
    });
  }

  void _postCommentOrReply() {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;

    final newItem = _CommentItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      author: 'You',
      text: text,
      time: 'Just now',
    );

    setState(() {
      if (_replyingTo != null) {
        _replyingTo!.replies.add(newItem);
        _replyingTo = null;
      } else {
        _comments.insert(0, newItem);
      }
      _commentController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final report = widget.report;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Discussion'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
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
                                report.category.toUpperCase(),
                                style: const TextStyle(
                                  color: AppTheme.primaryBlue,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            Text(
                              report.status,
                              style: const TextStyle(
                                color: AppTheme.mutedText,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          report.title,
                          style: const TextStyle(
                            color: AppTheme.deepNavy,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          report.description,
                          style: const TextStyle(
                            color: AppTheme.mutedText,
                            fontSize: 14,
                            height: 1.45,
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
                                report.locationName,
                                style: const TextStyle(
                                  color: AppTheme.deepNavy,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            TextButton.icon(
                              onPressed: _toggleReportLike,
                              icon: Icon(
                                _isReportLiked
                                    ? Icons.thumb_up_rounded
                                    : Icons.thumb_up_outlined,
                                size: 18,
                                color: AppTheme.primaryBlue,
                              ),
                              label: Text(
                                '$_reportLikes',
                                style: const TextStyle(
                                  color: AppTheme.primaryBlue,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Comments (${_comments.length})',
                  style: const TextStyle(
                    color: AppTheme.deepNavy,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                ..._comments.map((comment) => _buildCommentCard(comment)),
              ],
            ),
          ),
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildCommentCard(_CommentItem comment, {bool isReply = false}) {
    return Padding(
      padding: EdgeInsets.only(
        left: isReply ? 32 : 0,
        bottom: 10,
      ),
      child: Card(
        color: isReply ? AppTheme.softSurface : AppTheme.pureWhite,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    comment.author,
                    style: const TextStyle(
                      color: AppTheme.deepNavy,
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                  Text(
                    comment.time,
                    style: const TextStyle(
                      color: AppTheme.mutedText,
                      fontSize: 11.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                comment.text,
                style: const TextStyle(
                  color: AppTheme.deepNavy,
                  fontSize: 13.5,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        comment.isLiked = !comment.isLiked;
                        comment.likes += comment.isLiked ? 1 : -1;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 4,
                        horizontal: 4,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            comment.isLiked
                                ? Icons.thumb_up_rounded
                                : Icons.thumb_up_outlined,
                            size: 15,
                            color: AppTheme.primaryBlue,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${comment.likes}',
                            style: const TextStyle(
                              color: AppTheme.primaryBlue,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (!isReply) ...[
                    const SizedBox(width: 14),
                    InkWell(
                      onTap: () => setState(() => _replyingTo = comment),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 4,
                        ),
                        child: Text(
                          'Reply',
                          style: TextStyle(
                            color: AppTheme.mutedText,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              if (comment.replies.isNotEmpty) ...[
                const SizedBox(height: 8),
                ...comment.replies.map(
                  (reply) => _buildCommentCard(reply, isReply: true),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      decoration: const BoxDecoration(
        color: AppTheme.pureWhite,
        border: Border(top: BorderSide(color: AppTheme.subtleBorder)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_replyingTo != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    Text(
                      'Replying to ${_replyingTo!.author}',
                      style: const TextStyle(
                        color: AppTheme.primaryBlue,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: () => setState(() => _replyingTo = null),
                      child: const Icon(
                        Icons.close_rounded,
                        size: 16,
                        color: AppTheme.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _postCommentOrReply(),
                    decoration: InputDecoration(
                      hintText: _replyingTo != null
                          ? 'Write a reply...'
                          : 'Add a comment...',
                      filled: true,
                      fillColor: AppTheme.softSurface,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide:
                            const BorderSide(color: AppTheme.subtleBorder),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide:
                            const BorderSide(color: AppTheme.subtleBorder),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: _postCommentOrReply,
                  style: IconButton.styleFrom(
                    backgroundColor: AppTheme.primaryBlue,
                    foregroundColor: AppTheme.pureWhite,
                  ),
                  icon: const Icon(Icons.send_rounded, size: 20),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
