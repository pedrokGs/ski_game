import 'package:flame/components.dart';

class Slope extends SpriteComponent {
  Slope() : super(size: Vector2(720, 300), priority: 2);
  double initialInclination = 10;
  double angleDegrees = 10;

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load("slope.png");
    anchor = Anchor.topCenter;
    position = Vector2(280, 500);
    angle = angleDegrees * 3.14159 / 180;
  }

  void setInclination(double degrees) {
    angleDegrees = degrees;
    angle = degrees * 3.14159 / 180;
  }

  void reset() {
    angleDegrees = initialInclination;
    angle = initialInclination * 3.14159 / 180;

    position = Vector2(350, 800);
  }
}
