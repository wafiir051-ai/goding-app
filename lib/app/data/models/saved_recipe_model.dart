import 'tutorial_model.dart';

class SavedRecipe {
  const SavedRecipe({required this.tutorial, required this.note});

  factory SavedRecipe.fromMap(String id, Map<String, dynamic> data) => SavedRecipe(
    tutorial: Tutorial(
      id: id,
      name: data['name'] as String? ?? '',
      thumbnail: data['thumbnail'] as String? ?? '',
      category: data['category'] as String? ?? '',
      author: data['author'] as String? ?? '',
    ),
    note: data['note'] as String? ?? '',
  );

  final Tutorial tutorial;
  final String note;

  Map<String, dynamic> toMap() => {
    'name': tutorial.name,
    'thumbnail': tutorial.thumbnail,
    'category': tutorial.category,
    'author': tutorial.author,
    'note': note,
  };
}
