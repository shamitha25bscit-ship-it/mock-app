import 'dart:convert';

class SelfIntroDraft {
  const SelfIntroDraft({
    required this.id,
    required this.title,
    required this.content,
    required this.updatedAt,
  });

  final String id;
  final String title;
  final String content;
  final DateTime updatedAt;

  SelfIntroDraft copyWith({
    String? id,
    String? title,
    String? content,
    DateTime? updatedAt,
  }) {
    return SelfIntroDraft(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'content': content,
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory SelfIntroDraft.fromJson(Map<String, dynamic> json) {
    return SelfIntroDraft(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? 'Untitled Intro',
      content: json['content'] as String? ?? '',
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  static List<SelfIntroDraft> decodeList(String raw) {
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(SelfIntroDraft.fromJson)
        .toList();
  }

  static String encodeList(List<SelfIntroDraft> items) =>
      jsonEncode(items.map((e) => e.toJson()).toList());
}
