import 'package:flutter/cupertino.dart';
import 'package:training_flutter/model/setting/setting_cell_base_data.dart';
import 'package:training_flutter/model/setting/setting_cell_type.dart';

class SettingCellData extends SettingCellBaseData{
  final bool isPremium;
  final String title;
  final IconData icon;
  final SettingCellType type;
  SettingCellData(this.isPremium, this.title, this.type, this.icon);
}