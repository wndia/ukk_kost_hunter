import 'package:flutter/material.dart';
import 'package:kost_hunter/models/komen_user.dart';

class CommentCard extends StatelessWidget {
  final KomenUser comment;
  final VoidCallback? onDelete; 

  const CommentCard({
    super.key,
    required this.comment,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        title: Text(
          comment.username,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(comment.content),
        trailing: onDelete != null
            ? IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: onDelete,
              )
            : null, // 
      ),
    );
  }
}
