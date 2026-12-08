sealed class AddMoneyState {
  const AddMoneyState();
}

class AddMoneyInitial extends AddMoneyState {
  const AddMoneyInitial();
}

class AddMoneyLoading extends AddMoneyState {
  const AddMoneyLoading();
}

class AddMoneySuccess extends AddMoneyState {
  const AddMoneySuccess(this.amount);
  final double amount;
}

class AddMoneyFailure extends AddMoneyState {
  const AddMoneyFailure(this.message);
  final String message;
}

