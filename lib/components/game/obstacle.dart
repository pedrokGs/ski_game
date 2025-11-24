import 'dart:ui';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:jogo_ski/game.dart';

class Obstacle extends SpriteComponent with HasGameReference<SkiGame> {
  double speed;

  Obstacle({
    required this.speed,
    required Vector2 position,
    required Vector2 size,
  }) : super(
    size: size,
    position: position,
    priority: 3
  );

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('obstacle.png');
    anchor = Anchor.center;
    // debugColor = const Color(0xFFFF0000);
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);

    position.x -= speed * dt;
    position.y -= (speed * 0.125) * dt;

    if (position.x < -size.x) {
      removeFromParent();
    }
  }
}
