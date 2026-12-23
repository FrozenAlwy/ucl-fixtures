import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/football_match.dart';

/// Stores the favorite matches of each user in Firestore.
class FavoritesService {
  CollectionReference<Map<String, dynamic>> _collection(String userId) {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('favorites');
  }

  Stream<List<FootballMatch>> watch(String userId) {
    return _collection(userId).orderBy('kickoff').snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => FootballMatch.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> add(String userId, FootballMatch match) {
    return _collection(userId).doc(match.id).set(match.toMap());
  }

  Future<void> remove(String userId, String matchId) {
    return _collection(userId).doc(matchId).delete();
  }
}
