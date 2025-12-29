class KomenUser {
  final int? id;
  final String username;
  final String content;
  final String date;
  final bool isUserComment;

  KomenUser({
    this.id,
    required this.username,
    required this.content,
    required this.date,
    this.isUserComment = false,
  });

  factory KomenUser.fromJson(Map<String, dynamic> json) {
    return KomenUser(
      id: json['id'],
      username: json['user']['name'] ?? 'Anonim',
      content: json['content'] ?? '',
      date: json['created_at'] ?? '',
      isUserComment: false, 
    );
  }
}
