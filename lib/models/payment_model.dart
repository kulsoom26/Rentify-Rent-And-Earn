class PaymentModel {
  final String personName;
  final String transactionType;
  final DateTime dateTime;
  final double amount;

  PaymentModel({
    required this.personName,
    required this.transactionType,
    required this.dateTime,
    required this.amount,
  });
}
