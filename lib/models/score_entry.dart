import 'package:hive/hive.dart';

part 'score_entry.g.dart';

@HiveType(typeId: 1)
class ScoreEntry {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final int coins;

  @HiveField(2)
  final double time;

  ScoreEntry({
    required this.name,
    required this.coins,
    required this.time,
  });
}
