class CardModel {
  final String nameOnCard;
  final String cardNumber;
  final String expiryDate;
  final String cvv;
  final String cardType;
  final String cardTypeIcon;

  CardModel(
      {required this.nameOnCard,
      required this.cardNumber,
      required this.expiryDate,
      required this.cvv,
      required this.cardType,
      required this.cardTypeIcon});
}
