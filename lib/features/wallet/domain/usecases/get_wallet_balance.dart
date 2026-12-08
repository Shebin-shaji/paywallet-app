import 'package:paywallet_app/features/wallet/domain/entities/wallet.dart';
import 'package:paywallet_app/features/wallet/domain/repositories/wallet_repository.dart';

class GetWalletBalance {
  const GetWalletBalance(this._repository);
  final WalletRepository _repository;

  Future<Wallet> call() => _repository.getWalletBalance();
}

