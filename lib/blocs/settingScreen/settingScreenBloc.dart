import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:training_flutter/model/setting/setting_cell_base_data.dart';
import 'package:training_flutter/model/setting/setting_cell_data.dart';
import 'package:training_flutter/model/setting/setting_cell_title_data.dart';
import 'package:training_flutter/model/setting/setting_cell_type.dart';
import 'settingScreenEvent.dart';
import 'settingScreenState.dart';

class SettingScreenBloc extends Bloc<SettingScreenEvent, SettingScreenState> {
  SettingScreenBloc() : super(InitializedSettingScreenState(settingCellBaseData: [])) {
    on<InitSettingEvent>((event, emit) {
      List<SettingCellBaseData> data = [
        SettingCellTitleData("Company settings"),
        SettingCellData(false, "leave types", SettingCellType.leaveType, Icons.calendar_month),
        SettingCellData(false, "Leave policies", SettingCellType.leavePolicy, Icons.shield),
        SettingCellData(false, "Locations and holidays", SettingCellType.locationAndHolidays, Icons.map),
        SettingCellData(false, "Work schedule", SettingCellType.workSchedule, Icons.calendar_today_sharp),
        SettingCellData(false, "Calendar options", SettingCellType.calendarOption, Icons.cabin),
        SettingCellData(false, "Reset Balance", SettingCellType.resetBalance, Icons.calendar_view_month_sharp),
        SettingCellData(true, "Teams", SettingCellType.team, Icons.person),
        SettingCellData(false, "Blockout dates", SettingCellType.blockOutData, Icons.calendar_today_rounded),
        SettingCellTitleData("Accounts settings"),
        SettingCellData(false, "employee profile", SettingCellType.blockOutData, Icons.person_pin_circle),
      ];
      emit(InitializedSettingScreenState(settingCellBaseData: data));
    });
  }
}
