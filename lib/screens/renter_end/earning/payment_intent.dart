import 'dart:developer';

import 'package:flutter_stripe/flutter_stripe.dart';

Future<void> payWithStripe(Map<String, dynamic> paymentResponse) async {
  try {
    final clientSecret = paymentResponse["data"]["paymentIntent"]["client_secret"];
    if (clientSecret == null) {
      throw Exception("Client secret is null");
    }
    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: clientSecret,
        merchantDisplayName: 'Rentify',
      ),
    );
    await Stripe.instance.presentPaymentSheet();
    log("Payment completed successfully!");
    
  } on StripeException catch (e) {
    log("Stripe Error: ${e.error.localizedMessage}");
  } catch (e) {
    log("Unexpected Error: $e");
  }
}
