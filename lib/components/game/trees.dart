import 'package:flame/components.dart';

class Trees extends SpriteComponent {
  double speed = 100; // px/s

  Trees() : super(size: Vector2(700, 500), priority: 1);

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load("trees.png");
    anchor = Anchor.topLeft;
    position = Vector2(0, 400);
  }

  @override
  void update(double dt) {
    super.update(dt);

    x -= speed * dt;

    if (x + width < 0) {
      x = 700;
    }
  }
}
