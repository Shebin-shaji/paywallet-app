sealed class AddMoneyEvent {
  const AddMoneyEvent();
}

class SubmitAddMoney extends AddMoneyEvent {
  const SubmitAddMoney(this.amount);
  final double amount;
}

