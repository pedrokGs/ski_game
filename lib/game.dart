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

class SkiGame extends FlameGame with TapCallbacks, HasCollisionDetection, LongPressDetector {
  final WidgetRef ref;

  SkiGame(this.ref);

  late Skier skier;
  late Slope slope;
  late Background background;
  late TreesManager treesManager;
  late Timer spawnTimer;
  late Timer coinTimer;

  bool fingerDown = false;
  bool isInvincible = false;
  Timer? invincibleTimer;
  Timer? coinDrainTimer;
  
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

    spawnTimer.stop();
    coinTimer.stop();
    hideGameComponents();

    overlays.add('MainMenu');
  }

  void hideGameComponents() {
    skier.opacity = 0;
    slope.opacity = 0;
    treesManager.tree1.opacity = 0;
    treesManager.tree2.opacity = 0;
  }

  void showGameComponents(){
    skier.opacity = 1;
    slope.opacity = 1;
    treesManager.tree1.opacity = 1;
    treesManager.tree2.opacity = 1;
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

    invincibleTimer?.update(dt);
    coinDrainTimer?.update(dt);

    Future.microtask(() {
      ref.read(gameStateNotifierProvider.notifier).updatePlayTime(dt);
    });
    super.update(dt);
  }

  @override
  void onTapDown(TapDownEvent event) {
    skier.jump();
  }


  @override
  void onLongPressStart(LongPressStartInfo info) {
    fingerDown = true;
    startInvincibility();
  }

  @override
  void onLongPressEnd(LongPressEndInfo info) {
    fingerDown = false;
    stopInvincibility();
  }

  @override
  void onLongPressCancel() {
    fingerDown = false;
    stopInvincibility();
  }

  void pauseGame() {
    ref.read(gameStateNotifierProvider.notifier).pause();
    pauseEngine();
    spawnTimer.pause();
    coinTimer.pause();
    FlameAudio.bgm.pause();
  }

  void resumeGame() {
    ref.read(gameStateNotifierProvider.notifier).resume();
    resumeEngine();
    spawnTimer.start();
    coinTimer.start();
    FlameAudio.bgm.resume();
  }

  void resetGameWorld() {
    final toRemove = children.where((c) => c is Obstacle || c is Coin).toList();
    for (final c in toRemove) {
      remove(c);
    }

    spawnTimer.stop();
    coinTimer.stop();
  }

  void initializeGame(bool reset) {
    if (reset) {
      resetGameWorld();
      FlameAudio.bgm.stop();
      FlameAudio.bgm.play('bgm.mp3');
      skier.reset();
      slope.reset();
      ref.read(gameStateNotifierProvider.notifier).reset(userName: ref.read(gameStateNotifierProvider).userName);
    } else{
      showGameComponents();
    }

    spawnTimer.resume();
    coinTimer.resume();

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
    spawnTimer.resume();
    coinTimer.resume();
  }

  void startInvincibility() {
    isInvincible = true;
    skier.setInvincible(true);
    overlays.add("Invincibility");

    coinDrainTimer = Timer(1, repeat: true, onTick: () {
      final coins = ref.read(gameStateNotifierProvider).coins;

      if (coins <= 0) {
        stopInvincibility();
        return;
      }

      ref.read(gameStateNotifierProvider.notifier).removeCoin();
    });

    coinDrainTimer!.start();
  }

  void stopInvincibility() {
    isInvincible = false;
    skier.setInvincible(false);
    overlays.remove('Invincibility');

    coinDrainTimer?.stop();
    coinDrainTimer = null;
  }

  void saveScore() {
    ref.read(gameStateNotifierProvider.notifier).saveScoreToHive();
  }
}
