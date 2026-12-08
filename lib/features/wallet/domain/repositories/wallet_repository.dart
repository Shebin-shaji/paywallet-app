import 'package:paywallet_app/features/wallet/domain/entities/wallet.dart';

abstract interface class WalletRepository {
  Future<Wallet> getWalletBalance();
}

