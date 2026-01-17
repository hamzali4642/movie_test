import 'package:flutter/material.dart';
import '../models/seat_layout_state_model.dart';
import '../models/seat_model.dart';
import '../models/seat_state.dart';
import 'seat_widget.dart';

class SeatLayoutWidget extends StatelessWidget {
  final SeatLayoutStateModel stateModel;
  final void Function(int rowI, int colI, SeatState currentState)
  onSeatStateChanged;

  const SeatLayoutWidget({
    super.key,
    required this.stateModel,
    required this.onSeatStateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ...List<int>.generate(stateModel.rows, (rowI) => rowI).map<Widget>(
          (rowI) => Padding(
            padding: const EdgeInsets.only(bottom: 8), // Space between rows
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...List<int>.generate(stateModel.cols, (colI) => colI).map((
                  colI,
                ) {
                  final seatState = stateModel.currentSeatsState[rowI][colI];
                  return SeatWidget(
                    model: SeatModel(
                      seatState: seatState,
                      rowI: rowI,
                      colI: colI,
                      seatSvgSize: stateModel.seatSvgSize,
                      pathSelectedSeat: stateModel.pathSelectedSeat,
                      pathDisabledSeat: stateModel.pathDisabledSeat,
                      pathSoldSeat: stateModel.pathSoldSeat,
                      pathUnSelectedSeat: stateModel.pathUnSelectedSeat,
                      pathVipSeat: stateModel.pathVipSeat,
                    ),
                    onSeatStateChanged: onSeatStateChanged,
                  );
                }),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
