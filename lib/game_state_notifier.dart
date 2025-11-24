import 'package:flutter_riverpod/flutter_riverpod.dart';

class GameState {
  final int coins;
  final double playTime;
  final String userName;

  const GameState({
    this.coins = 10,
    this.playTime = 0.0,
    this.userName = "",
  });

  GameState copyWith({int? coins, double? playTime, String? userName}) =>
      GameState(
        coins: coins ?? this.coins,
        playTime: playTime ?? this.playTime,
        userName: userName ?? this.userName,
      );
}

class GameStateNotifier extends Notifier<GameState>{
  @override
  GameState build() {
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
}

final gameStateNotifierProvider = NotifierProvider(() => GameStateNotifier(),);
