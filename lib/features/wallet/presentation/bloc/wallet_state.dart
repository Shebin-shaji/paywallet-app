import 'package:paywallet_app/features/wallet/domain/entities/wallet.dart';

sealed class WalletState {
  const WalletState();
}

class WalletInitial extends WalletState {
  const WalletInitial();
}

class WalletLoading extends WalletState {
  const WalletLoading();
}

class WalletLoaded extends WalletState {
  const WalletLoaded(this.wallet);
  final Wallet wallet;
}

class WalletError extends WalletState {
  const WalletError(this.message);
  final String message;
}

