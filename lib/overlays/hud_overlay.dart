import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jogo_ski/game.dart';
import 'package:jogo_ski/game_state_notifier.dart';

class HudOverlay extends ConsumerWidget {
  final SkiGame game;

  const HudOverlay({super.key, required this.game});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameStateNotifierProvider);

    return Positioned(
      top: 40,
      left: 0,
      right: 0,
      child: Material(
        color: Colors.transparent,
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      gameState.userName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
        
                    // Coins
                    Row(
                      children: [
                        Image.asset("assets/images/coin.png", scale: 7.5),
                        const SizedBox(width: 8),
                        Text(
                          '${gameState.coins}',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
        
                    const SizedBox(height: 8),
        
                    // Timer
                    Row(
                      children: [
                        const Icon(Icons.timer, color: Colors.white, size: 28),
                        const SizedBox(width: 6),
                        Text(
                          '${gameState.playTime.toStringAsFixed(1)} s',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
        
              Padding(
                padding: const EdgeInsets.only(right: 20),
                child: IconButton(
                  iconSize: 36,
                  color: Colors.white,
                  icon: Icon(gameState.isPaused ? Icons.play_arrow : Icons.pause),
                  onPressed: () {
                    gameState.isPaused ? game.resumeGame() : game.pauseGame();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
