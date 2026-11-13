part of 'history_cubit.dart';

@immutable
sealed class HistoryState {}

final class HistoryInitial extends HistoryState {}

final class HistoryLoading extends HistoryState {}

final class HistoryLoaded extends HistoryState {
  final Map<DateTime,WorkSummary> data;
  HistoryLoaded(this.data);
}

final class HistoryEmpty extends HistoryState {
  final String message;
  HistoryEmpty(this.message);
}

final class HistoryError extends HistoryState {
  final String message;
  HistoryError(this.message);
}