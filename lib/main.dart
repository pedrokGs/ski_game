import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:jogo_ski/models/score_entry.dart';
import 'package:jogo_ski/ski_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  debugPaintBaselinesEnabled = false;
  debugPaintSizeEnabled = false;

  await Hive.initFlutter();
  Hive.registerAdapter(ScoreEntryAdapter());
  await Hive.openBox<ScoreEntry>('scores');

  runApp(
    ProviderScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const SkiGameApp(),
      ),
    ),
  );
}
