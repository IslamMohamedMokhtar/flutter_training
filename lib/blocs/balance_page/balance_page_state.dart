import 'package:equatable/equatable.dart';
import 'package:training_flutter/model/chart_data.dart';

abstract class BalancePageState extends Equatable {
  const BalancePageState();

  @override
  List<Object> get props => [];
}

class InitBalancePageState extends BalancePageState{
  final List<ChartData> chartData;
  const InitBalancePageState({required this.chartData});
  @override
  List<Object> get props => [chartData];
}
class EmptyState extends BalancePageState{
  const EmptyState();
}