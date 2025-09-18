abstract class BookingBase<T> {
  final T product;
  final String agreementDate;
  final String renteeName;
  final String rentalPeriod;
  final String bookingStatus;

  BookingBase({
    required this.product,
    required this.agreementDate,
    required this.renteeName,
    required this.rentalPeriod,
    required this.bookingStatus,
  });
}
