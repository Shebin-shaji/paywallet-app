class Wallet {
  const Wallet({
    required this.id,
    required this.balance,
    this.currency = 'INR',
  });

  final String id;
  final double balance;
  final String currency;
}

