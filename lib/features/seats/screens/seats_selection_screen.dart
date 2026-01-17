import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../bloc/seats_bloc.dart';
import '../models/seat_state.dart';
import '../models/seat_layout_state_model.dart';
import '../widgets/seat_layout_widget.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/widgets/app_button.dart';
import '../widgets/selected_seat_tag.dart';

class SeatsSelectionScreen extends StatelessWidget {
  final String movieId;
  final String movieTitle;
  final DateTime date;
  final String time;
  final String hall;

  const SeatsSelectionScreen({
    super.key,
    required this.movieId,
    required this.movieTitle,
    required this.date,
    required this.time,
    required this.hall,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SeatsBloc(),
      child: SeatsSelectionView(
        movieId: movieId,
        movieTitle: movieTitle,
        date: date,
        time: time,
        hall: hall,
      ),
    );
  }
}

class SeatsSelectionView extends StatefulWidget {
  final String movieId;
  final String movieTitle;
  final DateTime date;
  final String time;
  final String hall;

  const SeatsSelectionView({
    super.key,
    required this.movieId,
    required this.movieTitle,
    required this.date,
    required this.time,
    required this.hall,
  });

  @override
  State<SeatsSelectionView> createState() => _SeatsSelectionViewState();
}

class _SeatsSelectionViewState extends State<SeatsSelectionView> {
  // Seat layout: 10 rows with varying seat counts
  // Row 1: 14 seats, Rows 2-3: 16 seats, Rows 4-9: 16 seats, Row 10: 16 VIP seats
  static const int rows = 10;
  static const int maxCols = 20; // Maximum columns including aisles

  // Define the exact seat state for each row based on image
  List<List<SeatState>> _generateInitialSeatStates() {
    List<List<SeatState>> seatStates = [];

    for (int row = 0; row < rows; row++) {
      seatStates.add(_generateRowStates(row + 1));
    }

    return seatStates;
  }

  List<SeatState> _generateRowStates(int actualRow) {
    List<SeatState> rowStates = List.filled(maxCols, SeatState.empty);

    if (actualRow == 1) {
      // Row 1: 14 seats - Pattern: 2 disabled, 2 available, 2 disabled, 2 available, 2 disabled, 2 available
      // Blocks: [2 seats] aisle [2 seats] aisle [2 seats] aisle [2 seats] aisle [2 seats] aisle [2 seats]
      rowStates[0] = SeatState.disabled; // Seat 1
      rowStates[1] = SeatState.disabled; // Seat 2
      // Aisle at 2
      rowStates[3] = SeatState.unselected; // Seat 3
      rowStates[4] = SeatState.unselected; // Seat 4
      // Aisle at 5
      rowStates[6] = SeatState.disabled; // Seat 5
      rowStates[7] = SeatState.disabled; // Seat 6
      // Aisle at 8
      rowStates[9] = SeatState.unselected; // Seat 7
      rowStates[10] = SeatState.unselected; // Seat 8
      // Aisle at 11
      rowStates[12] = SeatState.disabled; // Seat 9
      rowStates[13] = SeatState.disabled; // Seat 10
      // Aisle at 14
      rowStates[15] = SeatState.unselected; // Seat 11
      rowStates[16] = SeatState.unselected; // Seat 12
      // Aisle at 17
      rowStates[18] = SeatState.disabled; // Seat 13
      rowStates[19] = SeatState.disabled; // Seat 14
    } else if (actualRow == 2) {
      // Row 2: 16 seats
      rowStates[0] = SeatState.unselected; // Seat 1
      rowStates[1] = SeatState.unselected; // Seat 2
      // Aisle at 2
      rowStates[3] = SeatState.disabled; // Seat 3
      rowStates[4] = SeatState.disabled; // Seat 4
      // Aisle at 5
      rowStates[6] = SeatState.unselected; // Seat 5
      rowStates[7] = SeatState.unselected; // Seat 6
      // Aisle at 8
      rowStates[9] = SeatState.disabled; // Seat 7
      rowStates[10] = SeatState
          .unselected; // Seat 8 (purple outline - treated as unselected)
      rowStates[11] = SeatState.unselected; // Seat 9
      // Aisle at 12
      rowStates[13] = SeatState.disabled; // Seat 10
      rowStates[14] = SeatState.disabled; // Seat 11
      // Aisle at 15
      rowStates[16] = SeatState.unselected; // Seat 12
      rowStates[17] = SeatState.unselected; // Seat 13
      // Aisle at 18
      rowStates[19] = SeatState.disabled; // Seat 14
      // rowStates[20] would be out of bounds, so we end here
    } else if (actualRow == 3) {
      // Row 3: 16 seats - has one gold selected seat
      rowStates[0] = SeatState.disabled; // Seat 1
      rowStates[1] = SeatState.disabled; // Seat 2
      // Aisle at 2
      rowStates[3] = SeatState.unselected; // Seat 3
      rowStates[4] = SeatState.unselected; // Seat 4
      // Aisle at 5
      rowStates[6] = SeatState.disabled; // Seat 5
      rowStates[7] = SeatState.disabled; // Seat 6
      // Aisle at 8
      rowStates[9] = SeatState.unselected; // Seat 7 (will be selected - gold)
      rowStates[10] = SeatState.unselected; // Seat 8
      rowStates[11] = SeatState.disabled; // Seat 9
      // Aisle at 12
      rowStates[13] = SeatState.disabled; // Seat 10
      rowStates[14] = SeatState.disabled; // Seat 11
      // Aisle at 15
      rowStates[16] = SeatState.unselected; // Seat 12
      rowStates[17] = SeatState.unselected; // Seat 13
      // Aisle at 18
      rowStates[19] = SeatState.disabled; // Seat 14
      // rowStates[20] would be out of bounds, so we end here
    } else if (actualRow >= 4 && actualRow <= 9) {
      // Rows 4-9: 20 seats with alternating pattern
      List<int> unavailableSeats = _getUnavailableSeatsForRow(actualRow);
      int seatNum = 1;
      for (int col = 0; col < maxCols; col++) {
        if (_isAisleColumn(col, actualRow)) continue;
        if (unavailableSeats.contains(seatNum)) {
          rowStates[col] = SeatState.disabled;
        } else {
          rowStates[col] = SeatState.unselected;
        }
        seatNum++;
      }
    } else if (actualRow == 10) {
      // Row 10: 20 seats, all VIP (dark purple)
      List<int> unavailableSeats = _getUnavailableSeatsForRow(actualRow);
      int seatNum = 1;
      for (int col = 0; col < maxCols; col++) {
        if (_isAisleColumn(col, actualRow)) continue;
        if (unavailableSeats.contains(seatNum)) {
          rowStates[col] = SeatState.disabled;
        } else {
          rowStates[col] = SeatState.vip; // VIP seats
        }
        seatNum++;
      }
    }

    return rowStates;
  }

  // Get unavailable seats for each row
  List<int> _getUnavailableSeatsForRow(int row) {
    Map<int, List<int>> unavailableMap = {
      4: [1, 2, 5, 6, 9, 10, 13, 14],
      5: [4, 5, 10, 11],
      6: [1, 2, 5, 6, 9, 10, 13, 14],
      7: [4, 5, 10, 11],
      8: [1, 2, 5, 6, 9, 10, 13, 14],
      9: [4, 5, 10, 11],
      10: [5, 6, 11, 12],
    };
    return unavailableMap[row] ?? [];
  }

  // Check if column is an aisle
  bool _isAisleColumn(int col, int row) {
    if (row == 1) {
      return col == 2 ||
          col == 5 ||
          col == 8 ||
          col == 11 ||
          col == 14 ||
          col == 17 ||
          col == 20 ||
          col == 23;
    } else if (row == 2 || row == 3) {
      return col == 2 ||
          col == 5 ||
          col == 8 ||
          col == 12 ||
          col == 15 ||
          col == 18 ||
          col == 21 ||
          col == 24;
    } else {
      return col == 2 ||
          col == 5 ||
          col == 8 ||
          col == 11 ||
          col == 14 ||
          col == 17 ||
          col == 20 ||
          col == 23;
    }
  }

  // Map column to seat number
  int _getSeatNumberFromColumn(int col, int row) {
    if (_isAisleColumn(col, row)) return -1;

    int seatNum = 1;
    for (int c = 0; c < col; c++) {
      if (!_isAisleColumn(c, row)) seatNum++;
    }

    // Validate seat number based on row
    if (row == 1 && seatNum > 14) return -1;
    if ((row == 2 || row == 3) && seatNum > 16) return -1;
    if (row >= 4 && seatNum > 16) return -1;

    return seatNum;
  }

  // Map row/col to our Seat model
  Seat _getSeatFromPosition(int row, int col) {
    int actualRow = row + 1;
    int actualSeat = _getSeatNumberFromColumn(col, actualRow);
    SeatType type = actualRow == 10 ? SeatType.vip : SeatType.regular;
    return Seat(row: actualRow, number: actualSeat, type: type);
  }

  List<List<SeatState>> seatStates = [];

  @override
  void initState() {
    super.initState();
    seatStates = _generateInitialSeatStates();
  }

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
              widget.movieTitle,
              style: AppFonts.poppinsSemiBold(
                fontSize: 16,
                color: AppColors.primary,
              ),
            ),
            Text(
              '${_formatDate(widget.date)} | ${widget.time} ${widget.hall}',
              style: AppFonts.poppinsRegular(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
      body: BlocBuilder<SeatsBloc, SeatsState>(
        builder: (context, state) {
          // Update seat states based on selected seats
          List<List<SeatState>> currentStates = [];
          for (int row = 0; row < rows; row++) {
            List<SeatState> rowStates = [];
            for (int col = 0; col < maxCols; col++) {
              if (_isAisleColumn(col, row + 1) ||
                  seatStates[row][col] == SeatState.empty) {
                rowStates.add(SeatState.empty);
                continue;
              }

              Seat seat = _getSeatFromPosition(row, col);
              bool isSelected = state.selectedSeats.any(
                (s) => s.row == seat.row && s.number == seat.number,
              );

              if (isSelected) {
                rowStates.add(SeatState.selected);
              } else {
                rowStates.add(seatStates[row][col]);
              }
            }
            currentStates.add(rowStates);
          }

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Screen indicator
                      Stack(
                        children: [
                          Image(image: AssetImage("assets/images/screen.png")),
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 15,
                            child: Text(
                              'SCREEN',
                              textAlign: TextAlign.center,
                              style: AppFonts.poppinsMedium(
                                fontSize: 8,
                                color: Color(0xff8F8F8F),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      // Seat Layout Widget
                      SizedBox(
                        width: double.maxFinite,
                        height: 500,
                        child: SeatLayoutWidget(
                          onSeatStateChanged: (rowI, colI, seatState) {
                            if (seatState == SeatState.empty) return;

                            Seat seat = _getSeatFromPosition(rowI, colI);

                            if (seatState == SeatState.selected) {
                              context.read<SeatsBloc>().add(SeatSelected(seat));
                            } else if (seatState == SeatState.unselected) {
                              context.read<SeatsBloc>().add(
                                SeatDeselected(seat),
                              );
                            }
                          },
                          stateModel: SeatLayoutStateModel(
                            pathDisabledSeat: 'assets/svg/sold_seat.svg',
                            pathSelectedSeat: 'assets/svg/selected_seat.svg',
                            pathSoldSeat: 'assets/svg/sold_seat.svg',
                            pathUnSelectedSeat:
                                'assets/svg/unselected_seat.svg',
                            pathVipSeat: 'assets/svg/vip_seat.svg',
                            rows: rows,
                            cols: maxCols,
                            seatSvgSize: 10,
                            currentSeatsState: currentStates,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Legend
                    ],
                  ),
                ),
              ),
              // Selected seats and total
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 4,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildLegendItem(
                          'assets/svg/selected_seat.svg',
                          'Selected',
                        ),
                        _buildLegendItem(
                          'assets/svg/sold_seat.svg',
                          'Not available',
                        ),

                        const SizedBox(width: 100),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        _buildLegendItem(
                          'assets/svg/vip_seat.svg',
                          'VIP (150\$)',
                        ),
                        _buildLegendItem(
                          'assets/svg/unselected_seat.svg',
                          'Regular (50\$)',
                        ),

                        const SizedBox(width: 100),
                      ],
                    ),
                    const SizedBox(height: 50),
                    if (state.selectedSeats.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: state.selectedSeats.map((seat) {
                              return SelectedSeatTag(
                                seat: seat,
                                onRemove: () {
                                  context.read<SeatsBloc>().add(
                                    SeatDeselected(seat),
                                  );
                                },
                              );
                            }).toList(),
                          ),
                        ),
                      ),

                    const SizedBox(height: 16),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 20,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              color: Color(0xffA6A6A6).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Total Price",
                                  style: AppFonts.poppinsRegular(
                                    fontSize: 10,
                                    color: AppColors.primary,
                                  ),
                                ),

                                Text(
                                  '\$ ${state.totalPrice.toStringAsFixed(0)}',
                                  style: AppFonts.poppinsSemiBold(
                                    fontSize: 16,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: AppButton(
                              text: 'Proceed to pay',
                              onPressed: state.selectedSeats.isNotEmpty
                                  ? () {}
                                  : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildLegendItem(String svgPath, String label) {
    return Expanded(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(svgPath, width: 20, height: 20),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppFonts.poppinsMedium(
              fontSize: 16,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
