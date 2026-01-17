part of 'booking_slot_bloc.dart';

class BookingSlotState extends Equatable {
  final String? selectedSlot;
  final DateTime? selectedDate;

  const BookingSlotState({this.selectedSlot, this.selectedDate});

  bool get isSlotSelected => selectedSlot != null;
  bool get isDateSelected => selectedDate != null;
  bool get canProceed => isSlotSelected && isDateSelected;

  BookingSlotState copyWith({String? selectedSlot, DateTime? selectedDate}) {
    return BookingSlotState(
      selectedSlot: selectedSlot ?? this.selectedSlot,
      selectedDate: selectedDate ?? this.selectedDate,
    );
  }

  @override
  List<Object?> get props => [selectedSlot, selectedDate];
}
