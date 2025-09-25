import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/make_move_usecase.dart';
import '../../domain/entities/game_entity.dart';
import 'game_event.dart';
import 'game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  final MakeMoveUseCase _makeMoveUseCase = MakeMoveUseCase();

  GameBloc() : super(GameState.initial()) {
    on<TapCellEvent>(_onTapCell);
    on<ResetGameEvent>(_onReset);
    on<ResetScoreEvent>(_onResetScores); // ✅ NEW
  }

  void _onTapCell(TapCellEvent event, Emitter<GameState> emit) {
    final updatedGame = _makeMoveUseCase.makeMove(state.game, event.index);

    int xWins = state.xWins;
    int oWins = state.oWins;
    int draws = state.draws;

    if (updatedGame.isGameOver && !state.game.isGameOver) {
      if (updatedGame.winner == 'X') xWins++;
      else if (updatedGame.winner == 'O') oWins++;
      else draws++;
    }

    emit(state.copyWith(game: updatedGame, xWins: xWins, oWins: oWins, draws: draws));
  }

  void _onReset(ResetGameEvent event, Emitter<GameState> emit) {
    emit(state.copyWith(game: GameEntity.initial()));
  }

  void _onResetScores(ResetScoreEvent event, Emitter<GameState> emit) {
    emit(GameState(
      state.game, // preserve board state
      xWins: 0,
      oWins: 0,
      draws: 0,
    ));
  }
}