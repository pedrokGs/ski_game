import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'game.dart';
import 'overlays/hud_overlay.dart';
import 'overlays/main_menu_overlay.dart';

class SkiGameApp extends ConsumerWidget {
  const SkiGameApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final skiGame = SkiGame(ref);

    return GameWidget<SkiGame>(
      game: skiGame,
      overlayBuilderMap: {
        "MainMenu": (BuildContext context, SkiGame game) => MainMenuOverlay(game: game),
        "HUD": (BuildContext context, SkiGame game) => HudOverlay(game: game),
      },
      initialActiveOverlays: const ['MainMenu'],
    );
  }
}
