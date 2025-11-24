import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:jogo_ski/game.dart';

class Coin extends SpriteComponent with HasGameReference<SkiGame> {
  final double speed;

  Coin({
    required this.speed,
    required Vector2 position,
    required Vector2 size,
  }) : super(
    position: position,
    size: size,
    anchor: Anchor.center,
    priority: 3,
  );

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('coin.png');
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
