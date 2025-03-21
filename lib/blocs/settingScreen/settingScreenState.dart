import 'package:equatable/equatable.dart';
import 'package:training_flutter/model/setting/setting_cell_base_data.dart';

abstract class SettingScreenState extends Equatable {

  const SettingScreenState();

  @override
  List<Object> get props => [];
}
class InitializedSettingScreenState extends SettingScreenState{
  final List<SettingCellBaseData> settingCellBaseData;
  const InitializedSettingScreenState({required this.settingCellBaseData});
  @override
  List<Object> get props => [settingCellBaseData];
}
