import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/saved_recipe_model.dart';

class SavedRepository {
  SavedRepository(this._db);

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> _saved(String uid) =>
      _db.collection('users').doc(uid).collection('saved');

  Stream<List<SavedRecipe>> watch(String uid) =>
      _saved(uid)
          .snapshots()
          .map((snapshot) => [for (final doc in snapshot.docs) SavedRecipe.fromMap(doc.id, doc.data())]);

  Future<void> save(String uid, SavedRecipe recipe) =>
      _saved(uid).doc(recipe.tutorial.id).set(recipe.toMap());

  Future<void> delete(String uid, String id) => _saved(uid).doc(id).delete();
}
