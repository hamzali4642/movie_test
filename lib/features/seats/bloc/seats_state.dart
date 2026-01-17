part of 'seats_bloc.dart';

class SeatsState extends Equatable {
  final List<Seat> selectedSeats;

  const SeatsState({this.selectedSeats = const []});

  double get totalPrice {
    double total = 0;
    for (var seat in selectedSeats) {
      total += seat.type == SeatType.vip ? 150 : 50;
    }
    return total;
  }

  SeatsState copyWith({List<Seat>? selectedSeats}) {
    return SeatsState(selectedSeats: selectedSeats ?? this.selectedSeats);
  }

  @override
  List<Object?> get props => [selectedSeats];
}
