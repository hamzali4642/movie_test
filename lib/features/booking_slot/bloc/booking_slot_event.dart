part of 'booking_slot_bloc.dart';

class BookingSlotEvent extends Equatable {
  const BookingSlotEvent();

  @override
  List<Object?> get props => [];
}

class SlotSelected extends BookingSlotEvent {
  final String slot;

  const SlotSelected(this.slot);

  @override
  List<Object?> get props => [slot];
}

class DateSelected extends BookingSlotEvent {
  final DateTime date;

  const DateSelected(this.date);

  @override
  List<Object?> get props => [date];
}
