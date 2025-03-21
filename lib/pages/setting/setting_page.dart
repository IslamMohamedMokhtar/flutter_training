import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:training_flutter/blocs/settingScreen/settingScreenBloc.dart';
import 'package:training_flutter/blocs/settingScreen/settingScreenEvent.dart';
import 'package:training_flutter/blocs/settingScreen/settingScreenState.dart';
import 'package:training_flutter/model/setting/setting_cell_data.dart';
import 'package:training_flutter/model/setting/setting_cell_title_data.dart';
import 'package:training_flutter/widgets/pro_badge.dart';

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
      body: BlocBuilder<SettingScreenBloc, SettingScreenState>(
        builder: (context, state) {
          if (state is InitializedSettingScreenState) {
            return ListView.builder(
              itemCount: state.settingCellBaseData.length,
              itemBuilder: (context, index) {
                final item = state.settingCellBaseData[index];

                if (item is SettingCellTitleData) {
                  return ListTile(
                    title: Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color.fromARGB(255, 22, 154, 229),
                      ),
                    ),
                  );
                } else if (item is SettingCellData) {
                  return ListTile(
                    leading: Icon(
                      item.icon,
                      color: Color.fromARGB(255, 51, 51, 51),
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
                        if(item.isPremium) BroBadge()
                      ],
                    ),
                    onTap: () {
                      // Handle the click event here
                      print("Tapped on ${item.title}");
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
