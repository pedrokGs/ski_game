import 'package:flutter/material.dart';
import 'package:jogo_ski/components/game.dart';

class MainMenuOverlay extends StatefulWidget {
  final SkiGame game;
  const MainMenuOverlay({super.key, required this.game});

  @override
  State<MainMenuOverlay> createState() => _MainMenuOverlayState();
}

class _MainMenuOverlayState extends State<MainMenuOverlay> {
  final nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Material(
      color: Colors.white.withValues(alpha: 0.5),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Go Skiing', style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder()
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
                  widget.game.overlays.remove('MainMenu');
                  widget.game.initializeGame(false);
                },
                child: const Text('Start Game'),
              ),
            ),

            const SizedBox(height: 24,),

            SizedBox(
              width: 200,
              height: 75,
              child: ElevatedButton(
                onPressed: () {

                },
                child: const Text('Rankings'),
              ),
            ),

            const SizedBox(height: 24,),

            SizedBox(
              width: 200,
              height: 75,
              child: ElevatedButton(
                onPressed: () {

                },
                child: const Text('Setting'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
