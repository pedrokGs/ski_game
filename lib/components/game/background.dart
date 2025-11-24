import 'dart:async';

import 'package:flame/components.dart';
import 'package:jogo_ski/game.dart';

class Background extends SpriteComponent with HasGameReference<SkiGame>{
  Background() : super(size: Vector2.all(1), priority: 0);
  
  @override
  FutureOr<void> onLoad() async {
    sprite = await Sprite.load('bg.jpg');
    
    size = Vector2(game.size.x, game.size.y);
    anchor = Anchor.topLeft;
    position = Vector2.zero();
  }
}