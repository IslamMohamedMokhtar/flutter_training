import 'package:equatable/equatable.dart';

class MainScreenState extends Equatable {
  final int selectedIndex;

  const MainScreenState({required this.selectedIndex});

  @override
  List<Object> get props => [selectedIndex];
}
