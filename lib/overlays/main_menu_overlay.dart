import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jogo_ski/game.dart';
import 'package:jogo_ski/game_state_notifier.dart';

class MainMenuOverlay extends ConsumerStatefulWidget {
  final SkiGame game;
  const MainMenuOverlay({super.key, required this.game});

  @override
  ConsumerState<MainMenuOverlay> createState() => _MainMenuOverlayState();
}

class _MainMenuOverlayState extends ConsumerState<MainMenuOverlay> {
  final nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(gameStateNotifierProvider.notifier);

    return Material(
      color: Colors.white.withValues(alpha: 0.5),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Go Skiing',
              style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(),
                ),
                controller: nameController,
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: 200,
              height: 75,
              child: ElevatedButton(
                onPressed: () {
                  if (nameController.text.trim().isEmpty) {
                    showDialog(
                      context: context,
                      barrierDismissible: true, // ← permite fechar clicando fora
                      builder: (context) {
                        return Dialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          insetPadding: EdgeInsets.symmetric(horizontal: 40),
                          child: Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.warning_amber_rounded,
                                  color: Colors.redAccent,
                                  size: 48,
                                ),
                                SizedBox(height: 12),

                                Text(
                                  "Invalid!",
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                SizedBox(height: 8),

                                Text(
                                  "Enter a valid name",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.black87,
                                  ),
                                ),

                                SizedBox(height: 24),

                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.redAccent,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                  ),
                                  onPressed: () => Navigator.pop(context),
                                  child: Text("OK"),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                    return;
                  }
                  notifier.reset(userName: nameController.text.trim());
                  widget.game.resetGameWorld();
                  widget.game.overlays.remove('MainMenu');
                  widget.game.initializeGame(false);
                },
                child: const Text('Start Game'),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: 200,
              height: 75,
              child: ElevatedButton(
                onPressed: () {
                  widget.game.overlays.remove('MainMenu');
                  widget.game.overlays.add("Ranking");
                },
                child: const Text('Rankings'),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: 200,
              height: 75,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Setting'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
