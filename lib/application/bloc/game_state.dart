import '../../domain/entities/game_entity.dart';

class GameState {
  final GameEntity game;
  final int xWins;
  final int oWins;
  final int draws;

  const GameState(this.game, {this.xWins = 0, this.oWins = 0, this.draws = 0});

  GameState copyWith({
    GameEntity? game,
    int? xWins,
    int? oWins,
    int? draws,
  }) {
    return GameState(
      game ?? this.game,
      xWins: xWins ?? this.xWins,
      oWins: oWins ?? this.oWins,
      draws: draws ?? this.draws,
    );
  }

  GameState.initial() : this(GameEntity.initial());
}