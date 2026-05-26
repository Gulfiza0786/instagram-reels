class ReelModel {
  final String username;
  final String caption;
  final int likes;
  final String videoUrl;

  const ReelModel({
    required this.username,
    required this.caption,
    required this.likes,
    required this.videoUrl,
  });

  factory ReelModel.fromJson(Map<String, dynamic> json) {
    String readString(String key) =>
        ((json[key] ?? '') as String).trim();

    final rawUrl = json['videoUrl'] ?? json['url'] ?? '';

    return ReelModel(
      username: readString('username'),
      caption: readString('caption'),
      likes: ((json['likes'] ?? 0) as num).toInt(),
      videoUrl: (rawUrl as String).trim(),
    );
  }
}
