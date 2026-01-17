import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/seat_model.dart';
import '../models/seat_state.dart';

class SeatWidget extends StatefulWidget {
  final SeatModel model;
  final void Function(int rowI, int colI, SeatState currentState)
      onSeatStateChanged;

  const SeatWidget({
    super.key,
    required this.model,
    required this.onSeatStateChanged,
  });

  @override
  State<SeatWidget> createState() => _SeatWidgetState();
}

class _SeatWidgetState extends State<SeatWidget> {
  SeatState? seatState;
  int rowI = 0;
  int colI = 0;

  @override
  void initState() {
    super.initState();
    seatState = widget.model.seatState;
    rowI = widget.model.rowI;
    colI = widget.model.colI;
  }

  @override
  void didUpdateWidget(SeatWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.model.seatState != widget.model.seatState) {
      seatState = widget.model.seatState;
    }
  }

  @override
  Widget build(BuildContext context) {
    final safeCheckedSeatState = seatState;
    if (safeCheckedSeatState != null) {
      return GestureDetector(
        onTapUp: (_) {
          switch (seatState) {
            case SeatState.selected:
              {
                setState(() {
                  seatState = SeatState.unselected;
                  widget.onSeatStateChanged(rowI, colI, SeatState.unselected);
                });
              }
              break;
            case SeatState.unselected:
              {
                setState(() {
                  seatState = SeatState.selected;
                  widget.onSeatStateChanged(rowI, colI, SeatState.selected);
                });
              }
              break;
            case SeatState.vip:
              {
                setState(() {
                  seatState = SeatState.selected;
                  widget.onSeatStateChanged(rowI, colI, SeatState.selected);
                });
              }
              break;
            case SeatState.disabled:
            case SeatState.sold:
            case SeatState.empty:
            default:
              {}
              break;
          }
        },
        child: seatState != SeatState.empty
            ? Padding(
                padding: const EdgeInsets.all(2), // Add space between seats
                child: SvgPicture.asset(
                  _getSvgPath(safeCheckedSeatState),
                  height: widget.model.seatSvgSize.toDouble(),
                  width: widget.model.seatSvgSize.toDouble(),
                  fit: BoxFit.cover,
                ),
              )
            : SizedBox(
                height: widget.model.seatSvgSize.toDouble() + 4, // Add space for empty seats too
                width: widget.model.seatSvgSize.toDouble() + 4,
              ),
      );
    }
    return const SizedBox();
  }

  String _getSvgPath(SeatState state) {
    switch (state) {
      case SeatState.unselected:
        {
          return widget.model.pathUnSelectedSeat;
        }
      case SeatState.selected:
        {
          return widget.model.pathSelectedSeat;
        }
      case SeatState.vip:
        {
          return widget.model.pathVipSeat ?? widget.model.pathUnSelectedSeat;
        }
      case SeatState.disabled:
        {
          return widget.model.pathDisabledSeat;
        }
      case SeatState.sold:
        {
          return widget.model.pathSoldSeat;
        }
      case SeatState.empty:
        {
          return widget.model.pathDisabledSeat;
        }
    }
  }
}