import 'package:equatable/equatable.dart';

abstract class BalancePageEvent extends Equatable{
  const BalancePageEvent();

  @override
  List<Object> get props => [];
}
class InitBalancePageEvent extends BalancePageEvent{}
