import 'package:flame/components.dart';
import 'package:jogo_ski/components/game.dart';

class Trees extends SpriteComponent with HasGameReference<SkiGame>{
  Trees({required Vector2 position})
      : super(
    sprite: null,
    position: position,
    size: Vector2(900, 400),
    anchor: Anchor.center,
  );


  @override
  Future<void> onLoad() async {
    sprite = Sprite(game.images.fromCache('trees.png'));
  }
}