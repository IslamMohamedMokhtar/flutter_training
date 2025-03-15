import 'package:flutter_bloc/flutter_bloc.dart';
import 'main_screen_event.dart';
import 'main_screen_state.dart';

class MainScreenBloc extends Bloc<MainScreenEvent, MainScreenState> {
  MainScreenBloc() : super(const MainScreenState(selectedIndex: 0)) {
    on<NavBarClickEvent>((event, emit) {
      emit(MainScreenState(selectedIndex: event.newIndex));
    });
  }
}
