import 'package:flame/components.dart';
import 'package:flame_forge2d/flame_forge2d.dart';

class Player extends BodyComponent {
  final Vector2 position;
  late SpriteComponent sprite;


  Player({required this.position});


  @override
  Future<void> onLoad() async {
    super.onLoad();


    sprite = SpriteComponent(
      sprite: Sprite(game.images.fromCache('player.png')),
      size: Vector2(80, 80),
      anchor: Anchor.center,
    );


    add(sprite);
  }


  void jump() {
    body.applyLinearImpulse(Vector2(0, -20));
  }


  @override
  Body createBody() {
    final shape = CircleShape();
    shape.radius = 0.4;


    final bodyDef = BodyDef()
      ..type = BodyType.dynamic
      ..fixedRotation = true
      ..position = position / 100;


    final body = world.createBody(bodyDef)
      ..createFixture(FixtureDef(shape, friction: 0.1, density: 1.0));


    return body;
  }
}