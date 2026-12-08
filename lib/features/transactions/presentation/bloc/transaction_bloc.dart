import 'package:flutter/foundation.dart';
import 'package:paywallet_app/features/transactions/domain/usecases/get_transactions.dart';
import 'package:paywallet_app/features/transactions/presentation/bloc/transaction_event.dart';
import 'package:paywallet_app/features/transactions/presentation/bloc/transaction_state.dart';

class TransactionBloc extends ValueNotifier<TransactionState> {
  TransactionBloc(this._getTransactions) : super(const TransactionInitial());

  final GetTransactions _getTransactions;

  Future<void> add(TransactionEvent event) async {
    if (event is FetchTransactions) {
      value = const TransactionLoading();
      try {
        final items = await _getTransactions();
        value = TransactionLoaded(items);
      } catch (e) {
        value = TransactionError(e.toString());
      }
    }
  }
}

