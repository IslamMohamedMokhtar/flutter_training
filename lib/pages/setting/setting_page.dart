import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get_it/get_it.dart';
import 'package:training_flutter/blocs/settingScreen/settingScreenBloc.dart';
import 'package:training_flutter/blocs/settingScreen/settingScreenEvent.dart';
import 'package:training_flutter/blocs/settingScreen/settingScreenState.dart';
import 'package:training_flutter/model/setting/setting_cell_data.dart';
import 'package:training_flutter/model/setting/setting_cell_title_data.dart';
import 'package:training_flutter/widgets/circular_icon.dart';
import 'package:training_flutter/widgets/pro_badge.dart';

import '../../model/slidable_view_data.dart';
import '../../widgets/slidable_widget.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: GetIt.instance<SettingScreenBloc>()..add(InitSettingEvent()),
      child: const _SettingScreenContent(),
    );
  }
}

class _SettingScreenContent extends StatelessWidget {
  const _SettingScreenContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Setting")),
      body: Column(
        children: [
          const _HeaderSection(),
          Expanded(
            child: BlocBuilder<SettingScreenBloc, SettingScreenState>(
              builder: (context, state) {
                if (state is InitializedSettingScreenState) {
                  return _SettingsList(settings: state.settingCellBaseData);
                }
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Extracted header section for better separation
class _HeaderSection extends StatelessWidget {
  const _HeaderSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: CircularIconOnline(
              hasBorder: true,
              borderColor: Colors.red,
              icon: "https://media.licdn.com/dms/image/v2/C4D0BAQF_hAa7JjKfHg/company-logo_200_200/company-logo_200_200/0/1630562128211/enozom_software_logo?e=2147483647&v=beta&t=R9t2z1mm380Z8C7BT0BC3J4JrdKYnUmdc-tQHZGD9zE",
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(bottom: 5),
                child: Text("Company name"),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Padding(
                      padding: EdgeInsets.only(right: 8),
                      child: Icon(Icons.location_on),
                    ),
                    Text("Egypt"),
                  ],
                ),
              ),
              const BroBadge(),
            ],
          ),
        ],
      ),
    );
  }
}

// Extracted settings list into a separate widget
class _SettingsList extends StatelessWidget {
  final List<dynamic> settings;

  const _SettingsList({required this.settings});


  @override
  Widget build(BuildContext context) {
    final listOfAction = [
      SlidableViewData(onAction: () {}, title: "Edit", color: Colors.blue, iconData: Icons.edit),
      SlidableViewData(onAction: () {}, title: "Delete", color: Colors.red, iconData: Icons.delete),
    ];
    return SlidableAutoCloseBehavior(
      child: ListView.builder(
        itemCount: settings.length,
        itemBuilder: (context, index) {
          final item = settings[index];

          if (item is SettingCellTitleData) {
            return _TitleItem(title: item.title);
          } else if (item is SettingCellData) {
            return SlidableWidget(
              actions: listOfAction,
              view: _SettingItem(item: item),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );

  }
}

// Extracted Title Item
class _TitleItem extends StatelessWidget {
  final String title;

  const _TitleItem({required this.title});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: Color.fromARGB(255, 22, 154, 229),
        ),
      ),
    );
  }
}

// Extracted Setting Item
class _SettingItem extends StatelessWidget {
  final SettingCellData item;

  const _SettingItem({required this.item});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        item.icon,
        color: const Color.fromARGB(255, 51, 51, 51),
      ),
      title: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(3.0),
            child: Text(
              item.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Color.fromARGB(255, 51, 51, 51),
              ),
            ),
          ),
          if (item.isPremium) const BroBadge(),
        ],
      ),
      onTap: () => print("Tapped on ${item.title}"),
    );
  }
}
