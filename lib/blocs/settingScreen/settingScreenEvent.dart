import 'package:equatable/equatable.dart';

abstract class SettingScreenEvent extends Equatable {
  const SettingScreenEvent();

  @override
  List<Object> get props => [];
}

class InitSettingEvent extends SettingScreenEvent {

  const InitSettingEvent();

  @override
  List<Object> get props => [];
}
