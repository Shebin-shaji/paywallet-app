sealed class SendMoneyEvent {
  const SendMoneyEvent();
}

class SubmitSendMoney extends SendMoneyEvent {
  const SubmitSendMoney({required this.recipient, required this.amount});
  final String recipient;
  final double amount;
}

