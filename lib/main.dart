import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:jogo_ski/components/game.dart';
import 'package:jogo_ski/overlays/main_menu_overlay.dart';

void main() {
  runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: GameWidget<SkiGame>.controlled(
          gameFactory: SkiGame.new,
          overlayBuilderMap: {
            "MainMenu": (BuildContext context, SkiGame game) => MainMenuOverlay(game: game)
          },
          initialActiveOverlays: const ['MainMenu'],
        ),
      ),
  );
}