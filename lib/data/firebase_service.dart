import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/score_model.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collectionName = 'scores';

  Future<void> saveScore(ScoreModel score) async {
    try {
      final docRef = _firestore.collection(collectionName).doc(score.name);
      final doc = await docRef.get();
      if (doc.exists) {
        final existingScore = ScoreModel.fromJson(doc.data()!);
        if (score.score > existingScore.score) {
          await docRef.update({
            'score': score.score,
            'playCount': existingScore.playCount + 1,
          });
        } else {
          await docRef.update({
            'playCount': existingScore.playCount + 1,
          });
        }
      } else {
        await docRef.set(score.toJson());
      }
    } catch (e) {
      print('Error saving score: $e');
    }
  }

  Future<List<ScoreModel>> getHighScores() async {
    try {
      final querySnapshot = await _firestore
          .collection(collectionName)
          .orderBy('score', descending: true)
          .limit(10)
          .get();

      return querySnapshot.docs
          .map((doc) => ScoreModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      print('Error getting high scores: $e');
      return [];
    }
  }
}
