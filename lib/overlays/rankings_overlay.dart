import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jogo_ski/game.dart';
import '../models/score_entry.dart';
import '../game_state_notifier.dart';

class RankingsOverlay extends ConsumerWidget {
  final SkiGame game;
  const RankingsOverlay({super.key, required this.game});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ranking = ref
        .read(gameStateNotifierProvider.notifier)
        .getRankingFromHive();

    return Material(
      color: Colors.black.withValues(alpha: 0.5),
      child: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.85,
          height: MediaQuery.of(context).size.height * 0.6,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Rankings",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey.shade400),
                  ),
                ),
                child: const Row(
                  children: [
                    Expanded(flex: 1, child: Text("Rank", textAlign: TextAlign.center)),
                    Expanded(flex: 3, child: Text("Name")),
                    Expanded(flex: 2, child: Text("Coins", textAlign: TextAlign.center)),
                    Expanded(flex: 2, child: Text("Time", textAlign: TextAlign.center)),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              Expanded(
                child: ranking.isEmpty
                    ? const Center(child: Text("No scores yet"))
                    : ListView.builder(
                  itemCount: ranking.length,
                  itemBuilder: (context, index) {
                    final ScoreEntry s = ranking[index];

                    String medal = "";
                    if (index == 0) medal = "🥇";
                    if (index == 1) medal = "🥈";
                    if (index == 2) medal = "🥉";

                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Text(
                              "${index + 1} $medal",
                              textAlign: TextAlign.center,
                            ),
                          ),

                          Expanded(
                            flex: 3,
                            child: Text(s.name,
                                overflow: TextOverflow.ellipsis),
                          ),

                          Expanded(
                            flex: 2,
                            child: Text(
                              s.coins.toString(),
                              textAlign: TextAlign.center,
                            ),
                          ),

                          Expanded(
                            flex: 2,
                            child: Text(
                              s.time.toStringAsFixed(1),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),

              TextButton(
                onPressed: () {
                  game.overlays.remove("Ranking");
                  game.overlays.add("MainMenu");
                },
                child: const Text("Close"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
