import 'package:equatable/equatable.dart';

abstract class ManageStorageEvent extends Equatable{
  @override
  List<Object?> get props => [];
}
class InitManageStorageEvent extends ManageStorageEvent { }