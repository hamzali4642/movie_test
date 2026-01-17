import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/booking_slot_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/widgets/app_button.dart';
import '../../seats/screens/seats_selection_screen.dart';
import '../widgets/date_selector_item.dart';
import '../widgets/showtime_card.dart';

class BookingSlotScreen extends StatelessWidget {
  final String movieId;
  final String? movieTitle;
  final String? releaseDate;

  const BookingSlotScreen({
    super.key,
    required this.movieId,
    this.movieTitle,
    this.releaseDate,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BookingSlotBloc(),
      child: BookingSlotView(
        movieId: movieId,
        movieTitle: movieTitle,
        releaseDate: releaseDate,
      ),
    );
  }
}

class BookingSlotView extends StatelessWidget {
  final String movieId;
  final String? movieTitle;
  final String? releaseDate;

  const BookingSlotView({
    super.key,
    required this.movieId,
    this.movieTitle,
    this.releaseDate,
  });

  // Dummy data for dates and showtimes
  List<DateTime> get dates => List.generate(
    7,
    (index) => DateTime.now().add(Duration(days: index + 1)),
  );

  final List<Map<String, dynamic>> showtimes = const [
    {'time': '12:30', 'hall': 'Cinetech + Hall 1', 'price': 50, 'bonus': 2500},
    {'time': '13:30', 'hall': 'Cinetech', 'price': 75, 'bonus': 300},
    {'time': '15:00', 'hall': 'Cinetech + Hall 2', 'price': 50, 'bonus': 2500},
    {'time': '17:30', 'hall': 'Cinetech', 'price': 75, 'bonus': 300},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              movieTitle ?? 'Movie',
              style: AppFonts.poppinsSemiBold(
                fontSize: 16,
                color: AppColors.primary,
              ),
            ),
            if (releaseDate != null)
              Text(
                releaseDate!,
                style: AppFonts.poppinsRegular(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
          ],
        ),
      ),
      body: BlocBuilder<BookingSlotBloc, BookingSlotState>(
        builder: (context, state) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Date',
                    style: AppFonts.poppinsSemiBold(
                      fontSize: 18,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: dates.length,
                      itemBuilder: (context, index) {
                        final date = dates[index];
                        final isSelected =
                            state.selectedDate != null &&
                            _isSameDay(state.selectedDate!, date);
                        return DateSelectorItem(
                          date: date,
                          isSelected: isSelected,
                          onTap: () {
                            context.read<BookingSlotBloc>().add(
                              DateSelected(date),
                            );
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    height: 320,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: showtimes.length,
                      itemBuilder: (context, index) {
                        final showtime = showtimes[index];
                        final isSelected =
                            state.selectedSlot == showtime['time'];
                        return Padding(
                          padding: EdgeInsets.only(
                            right: index < showtimes.length - 1 ? 16 : 0,
                          ),
                          child: ShowtimeCard(
                            time: showtime['time'],
                            hall: showtime['hall'],
                            price: showtime['price'],
                            bonus: showtime['bonus'],
                            isSelected: isSelected,
                            onTap: () {
                              context.read<BookingSlotBloc>().add(
                                SlotSelected(showtime['time']),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 32),
                  AppButton(
                    text: 'Select Seats',
                    onPressed: state.canProceed
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SeatsSelectionScreen(
                                  movieId: movieId,
                                  movieTitle: movieTitle ?? 'Movie',
                                  date: state.selectedDate!,
                                  time: state.selectedSlot!,
                                  hall: _getHallForTime(state.selectedSlot!),
                                ),
                              ),
                            );
                          }
                        : null,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  String _getHallForTime(String time) {
    final showtime = showtimes.firstWhere(
      (st) => st['time'] == time,
      orElse: () => {'hall': 'Cinetech'},
    );
    return showtime['hall'];
  }
}
