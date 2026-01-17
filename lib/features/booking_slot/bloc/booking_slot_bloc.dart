import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'booking_slot_event.dart';
part 'booking_slot_state.dart';

class BookingSlotBloc extends Bloc<BookingSlotEvent, BookingSlotState> {
  BookingSlotBloc() : super(const BookingSlotState()) {
    on<SlotSelected>(_onSlotSelected);
    on<DateSelected>(_onDateSelected);
  }

  void _onSlotSelected(SlotSelected event, Emitter<BookingSlotState> emit) {
    emit(state.copyWith(selectedSlot: event.slot));
  }

  void _onDateSelected(DateSelected event, Emitter<BookingSlotState> emit) {
    emit(state.copyWith(selectedDate: event.date));
  }
}
