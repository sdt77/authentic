import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:authentic/Widget/article.dart';

class FirestoreService<T> {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String collectionPath;
  final T Function(Map<String, dynamic> data, String? id) fromFirestore;
  final Map<String, dynamic> Function(T model) toFirestore;

  FirestoreService({
    required this.collectionPath,
    required this.fromFirestore,
    required this.toFirestore,
  });

  // Ajouter un document
  Future<String> addDocument(T model) async {
    try {
      final docRef = _db.collection(collectionPath).doc();
      await docRef.set(toFirestore(model));
      return docRef.id;
    } catch (e) {
      print('Error adding document: $e');
      rethrow;
    }
  }

  // Mettre à jour un document
  Future<void> updateDocument(String id, T model) async {
    try {
      await _db.collection(collectionPath).doc(id).update(toFirestore(model));
    } catch (e) {
      print('Error updating document: $e');
      rethrow;
    }
  }

  // Supprimer un document
  Future<void> deleteDocument(String id) async {
    try {
      await _db.collection(collectionPath).doc(id).delete();
    } catch (e) {
      print('Error deleting document: $e');
      rethrow;
    }
  }

  // Récupérer un document par ID
  Future<T?> getDocument(String id) async {
    try {
      final doc = await _db.collection(collectionPath).doc(id).get();
      return doc.exists ? fromFirestore(doc.data()!, doc.id) : null;
    } catch (e) {
      print('Error getting document: $e');
      rethrow;
    }
  }

  // Récupérer tous les documents
  Future<List<T>> getAllDocuments() async {
    try {
      final querySnapshot = await _db.collection(collectionPath).get();
      return querySnapshot.docs
          .map((doc) => fromFirestore(doc.data(), doc.id))
          .toList();
    } catch (e) {
      print('Error getting all documents: $e');
      rethrow;
    }
  }

  // Stream de tous les documents
  Stream<List<T>> documentStream() {
    return _db.collection(collectionPath).snapshots().map((querySnapshot) {
      return querySnapshot.docs
          .map((doc) => fromFirestore(doc.data(), doc.id))
          .toList();
    });
  }

  // Requête avec filtres
  Stream<List<T>> queryDocuments({
    required String field,
    required dynamic value,
  }) {
    return _db
        .collection(collectionPath)
        .where(field, isEqualTo: value)
        .snapshots()
        .map((querySnapshot) {
      return querySnapshot.docs
          .map((doc) => fromFirestore(doc.data(), doc.id))
          .toList();
    });
  }
}

class ArticleService {
  final FirestoreService<Article> _firestoreService = FirestoreService<Article>(
    collectionPath: 'articles',
    fromFirestore: (data, id) => Article.fromFirestore(data, id),
    toFirestore: (article) => article.toFirestore(),
  );

  // Ajouter un nouvel article
  Future<String> addArticle(Article article) async {
    return await _firestoreService.addDocument(article);
  }

  // Récupérer tous les articles
  Stream<List<Article>> getArticlesStream() {
    return _firestoreService.documentStream();
  }

// Autres méthodes si nécessaire...
}