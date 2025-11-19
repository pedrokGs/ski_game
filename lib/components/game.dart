import 'dart:async';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame_forge2d/flame_forge2d.dart';
import 'package:jogo_ski/components/game/hill_slope_component.dart';
import 'package:jogo_ski/components/game/player_component.dart';
import 'package:jogo_ski/components/game/trees_components.dart';

class SkiGame extends Forge2DGame with TapCallbacks {
  late final SpriteComponent background;
  late Player player;
  late Trees trees;
  late HillSlope slope;
  String? playerName;

  SkiGame() : super(gravity: Vector2(0, 60), zoom: 1.0);

  @override
  FutureOr<void> onLoad() async {
    await images.loadAll([
      'bg.jpg',
      'coin.png',
      'obstacle.png',
      'pause.png',
      'play.png',
      'player.png',
      'trees.png',
      'slope.png',
    ]);

    final backgroundSprite = Sprite(images.fromCache('bg.jpg'));
    background = SpriteComponent(
      sprite: backgroundSprite,
      position: Vector2(0, 0),
      anchor: Anchor.topLeft,
    );

    add(background);
  }

  void initializeGame(bool loadHud) {
    trees = Trees(position: Vector2(size.x / 2, size.y - 350));
    add(trees);


    slope = HillSlope(
      position: Vector2(size.x / 2, size.y - 100),
      angle: 0.35,
    );
    add(slope);


    player = Player(position: Vector2(100, size.y - 300));
    add(player);
  }

  @override
  void onTapUp(TapUpEvent event) {
    player.jump();
  }

  void reset() {
    initializeGame(false);
  }
}
