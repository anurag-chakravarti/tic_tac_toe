import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../application/bloc/game_bloc.dart';
import '../../application/bloc/game_event.dart';
import '../../application/bloc/game_state.dart';
import '../../domain/entities/game_entity.dart';
import '../widgets/game_cell.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tic Tac Toe')),
      body: BlocConsumer<GameBloc, GameState>(
        listenWhen: (previous, current) =>
        current.game.isGameOver && current.game != previous.game,
        listener: (context, state) {
          final game = state.game;
          if (game.winner.isNotEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('🎉 ${game.winner} wins!')),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('🤝 It\'s a draw!')),
            );
          }
        },
        builder: (context, state) {
          final game = state.game;

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                game.isGameOver
                    ? (game.winner.isNotEmpty
                    ? 'Winner: ${game.winner}'
                    : 'It\'s a Draw!')
                    : 'Turn: ${game.currentPlayer == Player.X ? 'X' : 'O'}',
                style: const TextStyle(fontSize: 24),
              ),
              const SizedBox(height: 8),
              Text(
                'Score  |  X: ${state.xWins}   O: ${state.oWins}   Draws: ${state.draws}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                itemCount: 9,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 4,
                  crossAxisSpacing: 4,
                ),
                itemBuilder: (context, index) {
                  return GameCell(
                    index: index,
                    value: game.board[index],
                    isWinningCell: game.winningIndices.contains(index),
                    onTap: () {
                      context.read<GameBloc>().add(TapCellEvent(index));
                    },
                  );
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  context.read<GameBloc>().add(ResetGameEvent());
                },
                child: const Text('Restart'),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  context.read<GameBloc>().add(ResetScoreEvent());
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                child: const Text('Reset Scores'),
              ),
            ],
          );
        },
      ),
    );
  }
}