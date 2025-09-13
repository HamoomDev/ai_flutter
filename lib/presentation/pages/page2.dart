import 'package:flutter/material.dart';
import '../../data/firebase_service.dart';
import '../../domain/score_model.dart';

class Page2 extends StatefulWidget {
  @override
  _Page2State createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  final FirebaseService _firebaseService = FirebaseService();
  List<ScoreModel> _highScores = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchHighScores();
  }

  Future<void> _fetchHighScores() async {
    try {
      final scores = await _firebaseService.getHighScores();
      setState(() {
        _highScores = scores;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading scores: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('High Scores'),
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _highScores.isEmpty
              ? Center(child: Text('No scores yet'))
              : RefreshIndicator(
                  onRefresh: _fetchHighScores,
                  child: ListView.builder(
                    itemCount: _highScores.length,
                    itemBuilder: (context, index) {
                      final score = _highScores[index];
                      return ListTile(
                        title: Text(score.name),
                        subtitle: Text('Play Count: ${score.playCount}'),
                        trailing: Text('${score.score.toStringAsFixed(1)}s'),
                      );
                    },
                  ),
                ),
    );
  }
}
