import 'package:flutter/foundation.dart';
import 'package:paywallet_app/features/send_money/presentation/bloc/send_money_event.dart';
import 'package:paywallet_app/features/send_money/presentation/bloc/send_money_state.dart';

class SendMoneyBloc extends ValueNotifier<SendMoneyState> {
  SendMoneyBloc() : super(const SendMoneyInitial());

  Future<void> add(SendMoneyEvent event) async {
    if (event is SubmitSendMoney) {
      value = const SendMoneyLoading();
      value = SendMoneySuccess(
        recipient: event.recipient,
        amount: event.amount,
      );
    }
  }
}

