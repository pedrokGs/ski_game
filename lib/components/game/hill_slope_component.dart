import 'package:flame/components.dart';
import 'package:flame_forge2d/body_component.dart';
import 'package:flame_forge2d/flame_forge2d.dart';

class HillSlope extends BodyComponent {
  final Vector2 position;
  final double angle;
  late SpriteComponent sprite;


  HillSlope({required this.position, required this.angle});


  @override
  Future<void> onLoad() async {
    super.onLoad();


    sprite = SpriteComponent(
      sprite: Sprite(game.images.fromCache('slope.png')),
      size: Vector2(1200, 500),
      anchor: Anchor.center,
    );


    add(sprite);
  }

  @override
  Body createBody() {
    final shape = PolygonShape()
      ..setAsBox(
        6.0,
        0.2,
        Vector2.zero(),
        0,
      );


    final bodyDef = BodyDef()
      ..type = BodyType.static
      ..position = position / 100
      ..angle = angle;


    final body = world.createBody(bodyDef)
      ..createFixture(FixtureDef(shape, friction: 3.0));


    return body;
  }
}