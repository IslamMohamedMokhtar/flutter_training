import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:training_flutter/blocs/balance_page/balance_page_bloc.dart';
import 'package:training_flutter/blocs/balance_page/balance_page_event.dart';
import 'package:training_flutter/blocs/balance_page/balance_page_state.dart';
import 'package:training_flutter/pages/manage_storage/manage_storage_page.dart';
import 'package:training_flutter/widgets/empty_state.dart';
import 'package:training_flutter/widgets/stacked_bar_chart.dart';

class BalanceScreen extends StatelessWidget {
  const BalanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<BalancePageBloc>(
      child: BlocBuilder<BalancePageBloc, BalancePageState>(
        builder: (context, state) {
          if(state is InitBalancePageState) {
            return Scaffold(
              appBar: AppBar(title: Text("Balance")),
              body: Padding(
                padding: const EdgeInsets.all(8.0),
                child: StorageBarChart(chartData: state.chartData),
              ),
            );
          } else if(state is EmptyState) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: EmptyStateWidget(onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ManageStoragePage()),
                );

              }),
            );
          } else {
            return CircularProgressIndicator();
          }
        }
    )
      , create: (BuildContext context) => GetIt.instance<BalancePageBloc>()..add(InitBalancePageEvent()),
    );
  }
}
