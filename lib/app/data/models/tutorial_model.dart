import 'package:hive_ce/hive.dart';

part 'tutorial_model.g.dart';

@HiveType(typeId: 0)
class Tutorial {
  const Tutorial({
    required this.id,
    required this.name,
    this.thumbnail = '',
    this.category = '',
    this.author = '',
    this.description = '',
    this.body = '',
  });

  factory Tutorial.fromJson(Map<String, dynamic> json) {
    String text(Object? value) => value?.toString().trim() ?? '';
    final tags = [json['tag_list'], json['tags']].whereType<List<dynamic>>().firstOrNull ?? const [];
    final user = json['user'];
    return Tutorial(
      id: text(json['id']),
      name: text(json['title']),
      thumbnail: text(json['cover_image'] ?? json['social_image']),
      category: tags.take(3).map((tag) => '#$tag').join(' '),
      author: user is Map ? text(user['name']) : '',
      description: text(json['description']),
      body: text(json['body_markdown']),
    );
  }

  @HiveField(0)
  final String id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String thumbnail;
  @HiveField(3)
  final String category;
  @HiveField(4)
  final String author;
  @HiveField(5)
  final String description;
  @HiveField(6)
  final String body;

  static const materiPrefix = 'goding-';
  static const coverPrefix = 'cover:';

  bool get isMateri => id.startsWith(materiPrefix);
  String get sourceLanguage => isMateri ? 'id' : 'auto';

  String get subtitle => [author, category].where((e) => e.isNotEmpty).join(' · ');
}
