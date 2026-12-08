import 'package:paywallet_app/core/network/dio_client.dart';
import 'package:paywallet_app/core/network/network_info.dart';
import 'package:paywallet_app/features/add_money/presentation/bloc/add_money_bloc.dart';
import 'package:paywallet_app/features/authentication/data/datasources/auth_local_datasource.dart';
import 'package:paywallet_app/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:paywallet_app/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:paywallet_app/features/authentication/domain/repositories/auth_repository.dart';
import 'package:paywallet_app/features/authentication/domain/usecases/authenticate_biometric.dart';
import 'package:paywallet_app/features/authentication/domain/usecases/create_mpin.dart';
import 'package:paywallet_app/features/authentication/domain/usecases/send_otp.dart';
import 'package:paywallet_app/features/authentication/domain/usecases/verify_mpin.dart';
import 'package:paywallet_app/features/authentication/domain/usecases/verify_otp.dart';
import 'package:paywallet_app/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:paywallet_app/features/send_money/presentation/bloc/send_money_bloc.dart';
import 'package:paywallet_app/features/transactions/data/datasources/transaction_remote_datasource.dart';
import 'package:paywallet_app/features/transactions/data/repositories/transaction_repository_impl.dart';
import 'package:paywallet_app/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:paywallet_app/features/transactions/domain/usecases/get_transaction_details.dart';
import 'package:paywallet_app/features/transactions/domain/usecases/get_transactions.dart';
import 'package:paywallet_app/features/transactions/presentation/bloc/transaction_bloc.dart';
import 'package:paywallet_app/features/wallet/data/datasources/wallet_remote_datasource.dart';
import 'package:paywallet_app/features/wallet/data/repositories/wallet_repository_impl.dart';
import 'package:paywallet_app/features/wallet/domain/repositories/wallet_repository.dart';
import 'package:paywallet_app/features/wallet/domain/usecases/get_wallet_balance.dart';
import 'package:paywallet_app/features/wallet/presentation/bloc/wallet_bloc.dart';

/// Simple manual service locator wired across app layers.
final class Injection {
  Injection._();

  static String currentMpin = '1234';

  static final DioClient dioClient = DioClient();
  static const NetworkInfo networkInfo = NetworkInfoImpl();

  static final AuthRepository authRepository = AuthRepositoryImpl(
    remoteDataSource: AuthRemoteDataSourceImpl(dioClient),
    localDataSource: AuthLocalDataSourceImpl(),
  );

  static final WalletRepository walletRepository = WalletRepositoryImpl(
    WalletRemoteDataSourceImpl(dioClient),
  );

  static final TransactionRepository transactionRepository =
      TransactionRepositoryImpl(TransactionRemoteDataSourceImpl(dioClient));

  static AuthBloc createAuthBloc() => AuthBloc(
    sendOtp: SendOtp(authRepository),
    verifyOtp: VerifyOtp(authRepository),
    createMpin: CreateMpin(authRepository),
    verifyMpin: VerifyMpin(authRepository),
    authenticateBiometric: AuthenticateBiometric(authRepository),
  );

  static WalletBloc createWalletBloc() =>
      WalletBloc(GetWalletBalance(walletRepository));

  static TransactionBloc createTransactionBloc() =>
      TransactionBloc(GetTransactions(transactionRepository));

  static GetTransactionDetails createGetTransactionDetails() =>
      GetTransactionDetails(transactionRepository);

  static AddMoneyBloc createAddMoneyBloc() => AddMoneyBloc();

  static SendMoneyBloc createSendMoneyBloc() => SendMoneyBloc();
}

