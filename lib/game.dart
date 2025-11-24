import 'dart:math';

import 'package:flame/camera.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/extensions.dart';
import 'package:flame/game.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jogo_ski/components/game/background.dart';
import 'package:jogo_ski/components/game/obstacle.dart';
import 'package:jogo_ski/components/game/trees_manager.dart';
import 'package:jogo_ski/game_state_notifier.dart';
import 'package:vibration/vibration.dart';
import 'components/game/coin.dart';
import 'components/game/skier.dart';
import 'components/game/slope.dart';

class SkiGame extends FlameGame with TapCallbacks, HasCollisionDetection {
  final WidgetRef ref;

  SkiGame(this.ref);

  int coins = 10;
  double playTime = 0.0;

  late Skier skier;
  late Slope slope;
  late Background background;
  late TreesManager treesManager;
  late Timer spawnTimer;
  late Timer coinTimer;

  @override
  Future<void> onLoad() async {
    camera.viewport = FixedResolutionViewport(resolution: Vector2(720, 1280));

    background = Background();
    add(background);

    treesManager = TreesManager();
    add(treesManager);

    slope = Slope();
    add(slope);

    skier = Skier();
    add(skier);

    startObstacleTimer();
    startCoinTimer();

    FlameAudio.bgm.play('bgm.mp3');

    spawnTimer.start();
    pauseEngine();
    overlays.add('MainMenu');
  }

  void startObstacleTimer() {
    final cooldown = Random().nextDoubleBetween(2, 5);

    spawnTimer = Timer(
      cooldown,
      onTick: () {
        final size = Random().nextDoubleBetween(40, 75);

        add(
          Obstacle(
            speed: Random().nextDoubleBetween(200, 300),
            position: Vector2(800, 850),
            size: Vector2(size, size),
          ),
        );

        startObstacleTimer();
      },
    );

    spawnTimer.start();
  }

  void addCoin() {
    ref.read(gameStateNotifierProvider.notifier).addCoin();
  }

  void startCoinTimer() {
    final cooldown = Random().nextDoubleBetween(6, 12);
    final amount = Random().nextInt(3) + 1;
    final speed = Random().nextDoubleBetween(150, 250);

    coinTimer = Timer(
      cooldown,
      onTick: () {
        for (int i = 0; i < amount; i++) {
          add(
            Coin(
              speed: speed,
              position: Vector2(800 + (i * 60).toDouble(), 850 + (i * 10)),
              size: Vector2.all(50),
            ),
          );
        }

        startCoinTimer();
      },
    );

    coinTimer.start();
  }

  @override
  void update(double dt) {
    spawnTimer.update(dt);
    coinTimer.update(dt);
    Future.microtask(() {
      ref.read(gameStateNotifierProvider.notifier).updatePlayTime(dt);
    });
    super.update(dt);
  }

  @override
  void onTapDown(TapDownEvent event) {
    skier.jump();
  }

  void initializeGame(bool reset) {
    if (reset) {
      // resetar placar, velocidade, etc.
    }

    resumeEngine();
    overlays.remove('MainMenu');

    startGame();
    overlays.add("HUD");
  }

  void startGame() async {
    if (await Vibration.hasVibrator()) {
      Vibration.vibrate();
    }

    skier.reset();
    slope.reset();
  }
}
