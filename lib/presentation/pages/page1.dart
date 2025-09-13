import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'dart:math';
import '../../data/firebase_service.dart';
import '../../domain/score_model.dart';

class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  _Page1State createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  late MyFlappyBirdGame game;
  final FirebaseService _firebaseService = FirebaseService();

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    game = MyFlappyBirdGame(_firebaseService, context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GameWidget(game: game),
    );
  }
}

class MyFlappyBirdGame extends FlameGame with TapDetector {
  final FirebaseService firebaseService;
  final BuildContext context;
  late Bird bird;
  late PipeManager pipeManager;
  late TextComponent scoreText;
  double score = 0.0; // Score as time survived in seconds
  bool isGameOver = false;
  double gameSpeed = 200.0;

  MyFlappyBirdGame(this.firebaseService, this.context);

  @override
  Future<void> onLoad() async {
    bird = Bird();
    pipeManager = PipeManager();
    scoreText = TextComponent(
      text: '0.0',
      anchor: Anchor.topRight,
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    add(bird);
    add(pipeManager);
    add(scoreText);
  }

  @override
  void onMount() {
    super.onMount();
    scoreText.position = Vector2(size.x - 100, 50);
  }

  @override
  void onTap() {
    if (!isGameOver) {
      bird.flap();
    } else {
      resetGame();
    }
  }

  void resetGame() {
    bird.reset();
    pipeManager.reset();
    score = 0.0;
    scoreText.text = '0.0';
    isGameOver = false;
  }

  void gameOver() {
    isGameOver = true;
    showGameOverDialog();
  }

  void showGameOverDialog() {
    final TextEditingController nameController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Game Over'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Time Survived: ${score.toStringAsFixed(1)} seconds'),
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Enter your name'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              final name = nameController.text.isEmpty ? 'Anonymous' : nameController.text;
              final scoreModel = ScoreModel(name: name, score: score, playCount: 1);
              firebaseService.saveScore(scoreModel);
              Navigator.of(context).pop();
            },
            child: Text('Save Score'),
          ),
        ],
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!isGameOver) {
      // Update score by time survived
      score += dt;
      scoreText.text = score.toStringAsFixed(1);

      // Update game speed: increase by 1 every 10 seconds
      gameSpeed = 200.0 + (score ~/ 10) * 1.0;
      pipeManager.pipeSpeed = gameSpeed;

      // Check collisions
      for (final pipe in pipeManager.children) {
        if (pipe is Pipe && bird.toRect().overlaps(pipe.toRect())) {
          gameOver();
        }
      }
      // Check if bird is out of bounds
      if (bird.position.y < 0 || bird.position.y > size.y) {
        gameOver();
      }
    }
  }
}

class Bird extends RectangleComponent {
  double velocity = 0;
  final double gravity = 500;
  final double flapStrength = -200;

  Bird() : super(size: Vector2(50, 50), paint: Paint()..color = Colors.yellow);

  @override
  void onLoad() {
    position = Vector2(100, 300);
  }

  void flap() {
    velocity = flapStrength;
  }

  void reset() {
    position = Vector2(100, 300);
    velocity = 0;
  }

  @override
  void update(double dt) {
    super.update(dt);
    velocity += gravity * dt;
    position.y += velocity * dt;
  }
}

class Pipe extends RectangleComponent {
  Pipe(Vector2 position, Vector2 size) : super(position: position, size: size, paint: Paint()..color = Colors.green);
}

class PipeManager extends Component {
  double pipeSpeed = 200;
  final double pipeWidth = 80;

  @override
  void update(double dt) {
    super.update(dt);
    // Move pipes
    for (final child in children) {
      if (child is Pipe) {
        child.position.x -= pipeSpeed * dt;
        if (child.position.x + pipeWidth < 0) {
          remove(child);
        }
      }
    }
    // Add new pipes
    if (children.isEmpty || (children.last as Pipe).position.x < 600) {
      addPipe();
    }
  }

  void addPipe() {
    final random = Random();
    final topHeight = 50 + random.nextDouble() * 350; // Random height between 50 and 400
    final game = parent as MyFlappyBirdGame;
    final baseGap = 150.0 + random.nextInt(100); // Random initial gap between 150 and 249
    final gapIncrease = (game.score ~/ 10) * 100; // Increase by 100px every 10 seconds
    final pipeGap = baseGap + gapIncrease;
    final gameSize = game.size;
    final bottomHeight = gameSize.y - topHeight - pipeGap;

    add(Pipe(Vector2(800, 0), Vector2(pipeWidth, topHeight)));
    add(Pipe(Vector2(800, topHeight + pipeGap), Vector2(pipeWidth, bottomHeight)));
  }

  void reset() {
    for (final child in children.toList()) {
      remove(child);
    }
  }
}
