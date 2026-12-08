sealed class SendMoneyState {
  const SendMoneyState();
}

class SendMoneyInitial extends SendMoneyState {
  const SendMoneyInitial();
}

class SendMoneyLoading extends SendMoneyState {
  const SendMoneyLoading();
}

class SendMoneySuccess extends SendMoneyState {
  const SendMoneySuccess({required this.recipient, required this.amount});
  final String recipient;
  final double amount;
}

class SendMoneyFailure extends SendMoneyState {
  const SendMoneyFailure(this.message);
  final String message;
}

