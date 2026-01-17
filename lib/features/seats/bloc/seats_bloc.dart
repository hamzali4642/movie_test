import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'seats_event.dart';
part 'seats_state.dart';

class SeatsBloc extends Bloc<SeatsEvent, SeatsState> {
  SeatsBloc() : super(const SeatsState()) {
    on<SeatSelected>(_onSeatSelected);
    on<SeatDeselected>(_onSeatDeselected);
  }

  void _onSeatSelected(SeatSelected event, Emitter<SeatsState> emit) {
    final selectedSeats = List<Seat>.from(state.selectedSeats);
    if (!selectedSeats.contains(event.seat)) {
      selectedSeats.add(event.seat);
      emit(state.copyWith(selectedSeats: selectedSeats));
    }
  }

  void _onSeatDeselected(SeatDeselected event, Emitter<SeatsState> emit) {
    final selectedSeats = List<Seat>.from(state.selectedSeats);
    selectedSeats.removeWhere((s) => s.row == event.seat.row && s.number == event.seat.number);
    emit(state.copyWith(selectedSeats: selectedSeats));
  }
}

class Seat extends Equatable {
  final int row;
  final int number;
  final SeatType type;

  const Seat({
    required this.row,
    required this.number,
    required this.type,
  });

  @override
  List<Object?> get props => [row, number, type];
}

enum SeatType { regular, vip, unavailable, selected }
