import 'dart:ui';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/sprite.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:jogo_ski/game.dart';
import 'package:jogo_ski/components/game/coin.dart';
import 'package:jogo_ski/components/game/obstacle.dart';

class Skier extends SpriteComponent
    with HasGameReference<SkiGame>, CollisionCallbacks {
  double speed = 230;
  bool isJumping = false;
  double jumpVelocity = -500;
  double gravity = 700;
  double verticalVelocity = 0;
  final double groundY = 670;

  bool invincible = false;

  Skier() : super(size: Vector2(120, 120), priority: 4);

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('skier.png');
    position = Vector2(0, groundY);
    add(RectangleHitbox());
  }

  void reset() {
    position = Vector2(75, groundY);
    isJumping = false;
    verticalVelocity = 0;
    speed = 230;
  }

  void jump() {
    if (!isJumping) {
      isJumping = true;
      FlameAudio.play("jump.wav");
      verticalVelocity = jumpVelocity;
    }
  }

  void setInvincible(bool value) {
    invincible = value;

    if (invincible) {
      paint.color = const Color(0xFF000000);
    } else {
      paint.color = const Color(0xFFFFFFFF);
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (isJumping) {
      position.y += verticalVelocity * dt;
      verticalVelocity += gravity * dt;
    }

    if (position.y >= groundY) {
      position.y = groundY;
      verticalVelocity = 0;
      isJumping = false;
    }
  }

  @override
  void onCollisionStart(intersectionPoints, other) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is Coin) {
      print("[DEBUG] Colisão com Moeda");
      FlameAudio.play('coin.wav');
      game.addCoin();
      other.removeFromParent();
    }
    if (other is Obstacle) {
      if (invincible) {
        print("[DEBUG] Obstacle ignorado (invencível)");
        return;
      }

      print("[DEBUG] Colisão com Obstáculo");
      FlameAudio.play('game_over.wav');
      game.saveScore();
      game.pauseGame();
      game.overlays.add('GameOver');
    }
  }
}
