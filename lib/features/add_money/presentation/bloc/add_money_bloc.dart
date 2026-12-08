import 'package:flutter/foundation.dart';
import 'package:paywallet_app/features/add_money/presentation/bloc/add_money_event.dart';
import 'package:paywallet_app/features/add_money/presentation/bloc/add_money_state.dart';

class AddMoneyBloc extends ValueNotifier<AddMoneyState> {
  AddMoneyBloc() : super(const AddMoneyInitial());

  Future<void> add(AddMoneyEvent event) async {
    if (event is SubmitAddMoney) {
      value = const AddMoneyLoading();
      value = AddMoneySuccess(event.amount);
    }
  }
}

