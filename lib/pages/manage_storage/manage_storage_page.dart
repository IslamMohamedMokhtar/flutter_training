import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:training_flutter/blocs/manage_storage/manage_storage_bloc.dart';
import 'package:training_flutter/blocs/manage_storage/manage_storage_event.dart';
import 'package:training_flutter/blocs/manage_storage/manage_storage_state.dart';
import 'package:training_flutter/widgets/pie_chart_widget.dart';

class ManageStoragePage extends StatelessWidget {
  const ManageStoragePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ManageStorageBloc>(
      create:
          (BuildContext context) =>
              GetIt.instance<ManageStorageBloc>()
                ..add(InitManageStorageEvent()),
      child: BlocBuilder<ManageStorageBloc, ManageStorageState>(
        builder: (context, state) {
          return _widget(context, state);
        },
      ),
    );
  }

  Widget _widget(BuildContext context, ManageStorageState state) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage Storage")),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [ state is InitManageStorageState
                  ? PieChartWidget(chartData: state.chartData)
                  : const Padding(
                    padding: EdgeInsets.only(top: 20),
                    child: CircularProgressIndicator(),
                  ),
          ],
        ),
      ),
    );
  }
}
