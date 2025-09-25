import 'package:flutter/material.dart';

class GameCell extends StatelessWidget {
  final int index;
  final String value;
  final bool isWinningCell;
  final VoidCallback onTap;

  const GameCell({
    super.key,
    required this.index,
    required this.value,
    required this.isWinningCell,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: value.isEmpty ? onTap : null,
      child: Container(
        decoration: BoxDecoration(
          color: isWinningCell ? Colors.greenAccent.withOpacity(0.4) : Colors.blueGrey,
          border: Border.all(color: Colors.white),
        ),
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Text(
              value,
              key: ValueKey(value),
              style: TextStyle(
                fontSize: 48,
                color: value == 'X' ? Colors.redAccent : Colors.yellowAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
