import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:training_flutter/blocs/balance_page/balance_page_event.dart';
import 'package:training_flutter/blocs/balance_page/balance_page_state.dart';
import 'package:training_flutter/model/chart_data.dart';

class BalancePageBloc extends Bloc<BalancePageEvent, BalancePageState> {
  BalancePageBloc() : super(const InitBalancePageState(chartData: [])) {
    on<BalancePageEvent>((event, emit) {
      List<ChartData> chartList = [
        ChartData("Documents", 20, Colors.red),
        ChartData("Images", 24, Colors.orange),
        ChartData("Videos", 18, Colors.yellow),
        ChartData("How Tos", 15, Colors.grey),
        ChartData("Archives", 13, Colors.indigo),
        ChartData("Others", 10, Colors.deepPurple),
      ];
      emit(InitBalancePageState(chartData: chartList));
      // emit(EmptyState());
    });
  }
}
