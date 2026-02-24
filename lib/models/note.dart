import 'dart:convert';

class Note {
  final String id;
  String title;
  String content;
  DateTime updatedAt;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.updatedAt,
  });

  factory Note.create({String? title, String? content}) {
    final now = DateTime.now();
    return Note(
      id: now.millisecondsSinceEpoch.toString(),
      title: title ?? '',
      content: content ?? '',
      updatedAt: now,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'content': content,
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Note.fromJson(Map<String, dynamic> map) => Note(
    id: map['id'] as String,
    title: map['title'] as String? ?? '',
    content: map['content'] as String? ?? '',
    updatedAt: DateTime.parse(map['updatedAt'] as String),
  );

  static List<Note> listFromJson(String jsonString) {
    final decoded = json.decode(jsonString) as List<dynamic>;
    return decoded
        .map((e) => Note.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static String listToJson(List<Note> notes) =>
      json.encode(notes.map((e) => e.toJson()).toList());
}
