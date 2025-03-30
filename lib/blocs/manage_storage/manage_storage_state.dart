import 'package:equatable/equatable.dart';
import 'package:training_flutter/model/chart_data.dart';

abstract class ManageStorageState extends Equatable {
  const ManageStorageState();
  @override
  List<Object?> get props => [];
}
class InitManageStorageState extends ManageStorageState{

  final List<ChartData> chartData;
  const InitManageStorageState({required this.chartData});

  @override
  List<Object?> get props => [chartData];
}