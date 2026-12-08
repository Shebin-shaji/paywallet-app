import 'package:flutter/foundation.dart';
import 'package:paywallet_app/features/wallet/domain/usecases/get_wallet_balance.dart';
import 'package:paywallet_app/features/wallet/presentation/bloc/wallet_event.dart';
import 'package:paywallet_app/features/wallet/presentation/bloc/wallet_state.dart';

class WalletBloc extends ValueNotifier<WalletState> {
  WalletBloc(this._getWalletBalance) : super(const WalletInitial());

  final GetWalletBalance _getWalletBalance;

  Future<void> add(WalletEvent event) async {
    if (event is FetchWalletBalance) {
      value = const WalletLoading();
      try {
        final wallet = await _getWalletBalance();
        value = WalletLoaded(wallet);
      } catch (e) {
        value = WalletError(e.toString());
      }
    }
  }
}

