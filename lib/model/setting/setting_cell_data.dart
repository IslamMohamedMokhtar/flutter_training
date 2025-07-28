import 'package:flutter/cupertino.dart';
import 'package:training_flutter/model/setting/setting_cell_base_data.dart';
import 'package:training_flutter/model/setting/setting_cell_type.dart';

class SettingCellData extends SettingCellBaseData {
  final bool isPremium;
  final String title;
  final IconData icon;
  final SettingCellType type;
  final Color textColor;
  final VoidCallback? onTap;

  SettingCellData({
    required this.isPremium,
    required this.title,
    required this.type,
    required this.icon,
    required this.textColor,
    this.onTap,
  });
}
