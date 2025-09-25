abstract class GameEvent {}

class TapCellEvent extends GameEvent {
  final int index;
  TapCellEvent(this.index);
}

class ResetGameEvent extends GameEvent {}

class ResetScoreEvent extends GameEvent {} // ✅ NEW