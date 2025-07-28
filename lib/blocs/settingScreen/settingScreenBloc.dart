import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:training_flutter/model/setting/setting_cell_base_data.dart';
import 'package:training_flutter/model/setting/setting_cell_data.dart';
import 'package:training_flutter/model/setting/setting_cell_title_data.dart';
import 'package:training_flutter/model/setting/setting_cell_type.dart';
import '../../utils/app_router.dart';
import '../../utils/share_extension_util.dart';
import '../../utils/share_preferences_helper.dart';
import 'settingScreenEvent.dart';
import 'settingScreenState.dart';

class SettingScreenBloc extends Bloc<SettingScreenEvent, SettingScreenState> {
  final SharedPreferencesHelper _sharedPreferencesHelper;
  SettingScreenBloc(this._sharedPreferencesHelper) : super(InitializedSettingScreenState(settingCellBaseData: [])) {

    void onWidgetTap(SettingCellType type) {
      switch(type){
        case SettingCellType.logOut:
          _sharedPreferencesHelper.removeToken();
          AppRouter.router.go(AppRouter.loginPath);
          break;
        case SettingCellType.shareApp:
          ShareExtensionUtil().share("https://play.google.com/store/apps/details?id=com.example.myapp", "Cool app!");
          break;
        default:
          break;
      }
    }
    on<InitSettingEvent>((event, emit) {
      final color1 = Color(0xFF333333);
      final List<SettingCellBaseData> data = [
        SettingCellTitleData("Company settings"),
        SettingCellData(isPremium: false, title: "leave types", type: SettingCellType.leaveType, icon: Icons.calendar_month, textColor: color1),
        SettingCellData(isPremium: false, title: "Leave policies", type: SettingCellType.leavePolicy, icon: Icons.shield, textColor: color1),
        SettingCellData(isPremium: false, title: "Locations and holidays", type: SettingCellType.locationAndHolidays, icon: Icons.map, textColor: color1),
        SettingCellData(isPremium: false, title: "Work schedule", type: SettingCellType.workSchedule, icon: Icons.calendar_today_sharp, textColor: color1),
        SettingCellData(isPremium: false, title: "Calendar options", type: SettingCellType.calendarOption, icon: Icons.cabin, textColor: color1),
        SettingCellData(isPremium: false, title: "Reset Balance", type: SettingCellType.resetBalance, icon: Icons.calendar_view_month_sharp, textColor: color1),
        SettingCellData(isPremium: true, title: "Teams", type: SettingCellType.team, icon: Icons.person, textColor: color1),
        SettingCellData(isPremium: false, title: "Blockout dates", type: SettingCellType.blockOutData, icon: Icons.calendar_today_rounded, textColor: color1),
        SettingCellTitleData("Accounts settings"),
        SettingCellData(isPremium: false, title: "employee profile", type: SettingCellType.blockOutData, icon: Icons.person_pin_circle, textColor: color1),
        SettingCellTitleData("More"),
        SettingCellData(isPremium: false, title: "Share App", type: SettingCellType.shareApp, icon: Icons.share, textColor: color1, onTap: () => onWidgetTap(SettingCellType.shareApp)),
        SettingCellData(isPremium: false, title: "Log Out", type: SettingCellType.logOut, icon: Icons.logout, textColor: Color(0xFFD90303), onTap: () => onWidgetTap(SettingCellType.logOut)),
      ];
      emit(InitializedSettingScreenState(settingCellBaseData: data));
    });
  }
}
