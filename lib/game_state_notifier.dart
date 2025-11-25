import 'package:flame/game.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import 'models/score_entry.dart';

class GameState {
  final int coins;
  final double playTime;
  final String userName;
  final bool isPaused;

  const GameState({
    this.coins = 10,
    this.playTime = 0.0,
    this.userName = "",
    this.isPaused = false,
  });

  GameState copyWith({int? coins, double? playTime, String? userName, bool? isPaused}) =>
      GameState(
        coins: coins ?? this.coins,
        playTime: playTime ?? this.playTime,
        userName: userName ?? this.userName,
        isPaused: isPaused ?? this.isPaused
      );
}

class GameStateNotifier extends Notifier<GameState>{
  late final Box<ScoreEntry> scoreBox;

  @override
  GameState build() {
    scoreBox = Hive.box<ScoreEntry>('scores');
    return GameState();
  }

  void addCoin(){
    state = state.copyWith(coins: state.coins + 1);
  }

  void changeUserName(String newName){
    state = state.copyWith(userName: newName);
  }

  void updatePlayTime(double dt) {
    state = state.copyWith(playTime: state.playTime + dt);
  }

  void pause(){
    state = state.copyWith(isPaused: true);
  }

  void resume(){
    state = state.copyWith(isPaused: false);
  }

  void reset({required String userName}){
    state = GameState(userName: userName);
  }

  Future<void> saveScoreToHive() async {
    final entry = ScoreEntry(
      name: state.userName,
      coins: state.coins,
      time: state.playTime,
    );

    await scoreBox.add(entry);
  }

  List<ScoreEntry> getRankingFromHive() {
    final list = scoreBox.values.toList();

    list.sort((a, b) => b.time.compareTo(a.time));

    return list;
  }

  List<ScoreEntry> getTop(int n) {
    final ranking = getRankingFromHive();
    return ranking.take(n).toList();
  }

  List<ScoreEntry> loadScoresFromHive() {
    return scoreBox.values.toList();
  }

  Future<void> clearHiveRanking() async {
    await scoreBox.clear();
  }

  void removeCoin() {
    state = state.copyWith(coins: state.coins - 1);
  }
}

final gameStateNotifierProvider = NotifierProvider<GameStateNotifier, GameState>(GameStateNotifier.new);
