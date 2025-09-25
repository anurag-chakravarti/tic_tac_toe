enum Player { X, O }

class GameEntity {
  final List<String> board; // 9 elements: '', 'X', or 'O'
  final Player currentPlayer;
  final bool isGameOver;
  final String winner;
  final List<int> winningIndices;

  GameEntity({
    required this.board,
    required this.currentPlayer,
    required this.isGameOver,
    required this.winner,
    required this.winningIndices,
  });

  GameEntity.initial()
      : board = List.generate(9, (_) => ''),
        currentPlayer = Player.X,
        isGameOver = false,
        winner = '',
        winningIndices = const [];

  GameEntity copyWith({
    List<String>? board,
    Player? currentPlayer,
    bool? isGameOver,
    String? winner,
    List<int>? winningIndices,
  }) {
    return GameEntity(
      board: board ?? this.board,
      currentPlayer: currentPlayer ?? this.currentPlayer,
      isGameOver: isGameOver ?? this.isGameOver,
      winner: winner ?? this.winner,
      winningIndices: winningIndices ?? this.winningIndices,
    );
  }
}