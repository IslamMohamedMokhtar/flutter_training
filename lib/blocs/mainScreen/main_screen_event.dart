import 'package:equatable/equatable.dart';

abstract class MainScreenEvent extends Equatable {
  const MainScreenEvent();

  @override
  List<Object> get props => [];
}

class NavBarClickEvent extends MainScreenEvent {
  final int newIndex;

  const NavBarClickEvent(this.newIndex);

  @override
  List<Object> get props => [newIndex];
}
