part of 'seats_bloc.dart';

class SeatsEvent extends Equatable {
  const SeatsEvent();

  @override
  List<Object?> get props => [];
}

class SeatSelected extends SeatsEvent {
  final Seat seat;

  const SeatSelected(this.seat);

  @override
  List<Object?> get props => [seat];
}

class SeatDeselected extends SeatsEvent {
  final Seat seat;

  const SeatDeselected(this.seat);

  @override
  List<Object?> get props => [seat];
}
