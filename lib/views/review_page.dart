import 'package:flutter/material.dart';
import 'package:kost_hunter/models/komen_user.dart';
import 'package:kost_hunter/widget/comment_card.dart';
import 'package:kost_hunter/services/review_services.dart';

class ReviewPage extends StatefulWidget {
  final int kostId;
  final String kostTitle;
  final String imageUrl;
  final String price;
  final String location;
  final String gender;

  const ReviewPage({
    super.key,
    required this.kostId,
    required this.kostTitle,
    required this.imageUrl,
    required this.price,
    required this.location,
    required this.gender,
  });

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  final TextEditingController _commentController = TextEditingController();
  List<KomenUser> comments = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _fetchComments();
  }

  Future<void> _fetchComments() async {
    setState(() => isLoading = true);
    try {
      final data = await ReviewService.fetchComments(widget.kostId);
      setState(() => comments = data);
    } catch (e) {
      debugPrint('❌ Error fetch comments: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal memuat komentar')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> _addComment() async {
    final content = _commentController.text.trim();
    if (content.isEmpty) return;

    setState(() => isLoading = true);
    try {
      await ReviewService.addComment(widget.kostId, content);
      _commentController.clear();
      _fetchComments(); // refresh otomatis
    } catch (e) {
      debugPrint('❌ Error add comment: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal menambahkan komentar')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> _deleteComment(int commentId) async {
    setState(() => isLoading = true);
    try {
      await ReviewService.deleteComment(commentId);
      _fetchComments();
    } catch (e) {
      debugPrint('❌ Error delete comment: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal menghapus komentar')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFE1D1),
      appBar: AppBar(
        backgroundColor: const Color(0xFF331D2C),
        title: Text(widget.kostTitle, style: const TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
                    onRefresh: _fetchComments,
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(widget.imageUrl, fit: BoxFit.cover),
                        ),
                        const SizedBox(height: 12),
                        Text(widget.kostTitle,
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        Text(widget.price, style: const TextStyle(fontSize: 16)),
                        Text(widget.location, style: const TextStyle(fontSize: 14)),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFF331D2C)),
                          ),
                          child: Text("Gender: ${widget.gender}"),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Review & Komentar",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        if (comments.isEmpty)
                          const Text("Belum ada komentar."),
                        for (final comment in comments)
                          CommentCard(
                            comment: comment,
                            onDelete: comment.isUserComment
                                ? () => _deleteComment(comment.id!)
                                : null,
                          ),
                      ],
                    ),
                  ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    decoration: InputDecoration(
                      hintText: "Tulis komentar kamu...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _addComment,
                  icon: const Icon(Icons.send, color: Color(0xFF331D2C)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
