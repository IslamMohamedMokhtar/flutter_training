import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:training_flutter/blocs/manage_storage/manage_storage_event.dart';
import 'package:training_flutter/blocs/manage_storage/manage_storage_state.dart';
import 'package:training_flutter/model/chart_data.dart';

class ManageStorageBloc extends Bloc<ManageStorageEvent, ManageStorageState>{
  ManageStorageBloc(): super(const InitManageStorageState(chartData: [])){
   on<InitManageStorageEvent>((event, emit){
     List<ChartData> chartList = [
       ChartData("Documents", 20, Colors.red),
       ChartData("Images", 24, Colors.orange),
       ChartData("Videos", 18, Colors.yellow),
       ChartData("How Tos", 15, Colors.grey),
       ChartData("Archives", 13, Colors.indigo),
       ChartData("Others", 10, Colors.deepPurple),
     ];
     emit(InitManageStorageState(chartData: chartList));
   });
  }

}