import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(const DashboardState(selectedIndex: 1)) {
    on<DashboardTabChanged>(_onTabChanged);
  }

  void _onTabChanged(DashboardTabChanged event, Emitter<DashboardState> emit) {
    emit(state.copyWith(selectedIndex: event.index));
  }
}
