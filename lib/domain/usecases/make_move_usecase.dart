import '../entities/game_entity.dart';
import 'check_winner_usecase.dart';

class MakeMoveUseCase {
  GameEntity makeMove(GameEntity currentState, int index) {
    if (currentState.board[index] != '' || currentState.isGameOver) return currentState;

    final updatedBoard = List<String>.from(currentState.board);
    updatedBoard[index] = currentState.currentPlayer == Player.X ? 'X' : 'O';

    final (winner, indices) = CheckWinnerUseCase.checkWinner(updatedBoard);

    final isDraw = !updatedBoard.contains('') && winner == '';

    return currentState.copyWith(
      board: updatedBoard,
      currentPlayer: currentState.currentPlayer == Player.X ? Player.O : Player.X,
      isGameOver: winner != '' || isDraw,
      winner: winner,
      winningIndices: indices,
    );
  }
}