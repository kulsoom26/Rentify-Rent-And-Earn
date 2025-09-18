// import 'package:dio/dio.dart';
// import 'package:flutter_dotenv/flutter_dotenv.dart';

// class StripeService {
//   static const String _baseUrl = 'https://api.stripe.com';
//   static const String _createPaymentIntentEndpoint = '/v1/payment_intents';
//   static const String _createSetupIntentEndpoint = '/v1/setup_intents';
//   static const String _createCustomerEndpoint = '/v1/customers';

//   // Create Payment Intent for immediate charges
//   Future<String?> createPaymentIntent(int amount, String currency) async {
//     try {
//       const String url = "$_baseUrl$_createPaymentIntentEndpoint";
//       final Dio dio = Dio();

//       Map<String, dynamic> data = {
//         "amount": amount,
//         "currency": currency,
//         "payment_method_types[]":
//             "card", // Ensures you're creating intent for card payments
//       };

//       final response = await dio.post(
//         url,
//         data: data,
//         options: Options(
//           contentType: Headers.formUrlEncodedContentType,
//           headers: {
//             'Authorization': 'Bearer ${dotenv.env['STRIPE_SECRET_KEY']}',
//             'Content-Type': 'application/x-www-form-urlencoded',
//           },
//         ),
//       );

//       if (response.statusCode == 200) {
//         return response.data['client_secret'];
//       } else {
//         throw Exception('Failed to create payment intent: ${response.data}');
//       }
//     } catch (e) {
//       throw Exception('Failed to create payment intent: $e');
//     }
//   }

//   // Create Setup Intent for saving card details for future use
//   Future<String?> createSetupIntent(String customerId) async {
//     try {
//       const String url = "$_baseUrl$_createSetupIntentEndpoint";
//       final Dio dio = Dio();

//       Map<String, dynamic> data = {
//         "customer": customerId,
//         "payment_method_types[]": "card",
//       };

//       final response = await dio.post(
//         url,
//         data: data,
//         options: Options(
//           contentType: Headers.formUrlEncodedContentType,
//           headers: {
//             'Authorization': 'Bearer ${dotenv.env['STRIPE_SECRET_KEY']}',
//             'Content-Type': 'application/x-www-form-urlencoded',
//           },
//         ),
//       );

//       if (response.statusCode == 200) {
//         return response.data['client_secret'];
//       } else {
//         throw Exception('Failed to create setup intent: ${response.data}');
//       }
//     } catch (e) {
//       throw Exception('Failed to create setup intent: $e');
//     }
//   }

//   Future<String?> createPaymentMethod(
//       String cardNumber, int expMonth, int expYear, String cvc) async {
//     try {
//       print("createPaymentMethod $cardNumber $expMonth $expYear $cvc");
//       const String url = '$_baseUrl/v1/payment_methods';
//       final Dio dio = Dio();

//       final Map<String, dynamic> data = {
//         "type": "card",
//         "card[number]": cardNumber,
//         "card[exp_month]": expMonth,
//         "card[exp_year]": expYear,
//         "card[cvc]": cvc,
//       };

//       final response = await dio.post(
//         url,
//         data: data,
//         options: Options(
//           contentType: Headers.formUrlEncodedContentType,
//           headers: {
//             'Authorization': 'Bearer ${dotenv.env['STRIPE_SECRET_KEY']}',
//           },
//         ),
//       );

//       print("response.statusCode ${response.statusCode}");
//       if (response.statusCode == 200) {
//         return response.data['id'];
//       } else {
//         print(response.data);
//         throw Exception('Failed to create payment method: ${response.data}');
//       }
//     } catch (e) {
//       print("error: $e");
//       throw Exception('Failed to create payment method: $e');
//     }
//   }

//   // Add a method to attach the payment method to the customer
//   Future<void> attachPaymentMethodToCustomer(
//       String customerId, String paymentMethodId) async {
//     try {
//       final String url =
//           '$_baseUrl/v1/customers/$customerId/payment_methods/$paymentMethodId';
//       final Dio dio = Dio();
//       final Map<String, dynamic> data = {
//         "type": "card",
//       };

//       final response = await dio.post(
//         url,
//         data: data,
//         options: Options(
//           contentType: Headers.formUrlEncodedContentType,
//           headers: {
//             'Authorization': 'Bearer ${dotenv.env['STRIPE_SECRET_KEY']}',
//             'Content-Type': 'application/x-www-form-urlencoded',
//           },
//         ),
//       );

//       if (response.statusCode != 200) {
//         throw Exception(
//             'Failed to attach payment method to customer: ${response.data}');
//       }
//     } catch (e) {
//       throw Exception('Failed to attach payment method to customer: $e');
//     }
//   }

//   // Method for creating a Stripe customer
//   Future<String?> createCustomer({
//     required String email,
//     String? name,
//     String? phone,
//   }) async {
//     try {
//       const String url = "$_baseUrl$_createCustomerEndpoint";
//       final Dio dio = Dio();

//       Map<String, dynamic> data = {
//         "email": email,
//         if (name != null) "name": name,
//         if (phone != null) "phone": phone,
//       };

//       final response = await dio.post(
//         url,
//         data: data,
//         options: Options(
//           contentType: Headers.formUrlEncodedContentType,
//           headers: {
//             'Authorization': 'Bearer ${dotenv.env['STRIPE_SECRET_KEY']}',
//             'Content-Type': 'application/x-www-form-urlencoded',
//           },
//         ),
//       );

//       if (response.statusCode == 200) {
//         return response.data['id'];
//       } else {
//         throw Exception('Failed to create customer: ${response.data}');
//       }
//     } catch (e) {
//       throw Exception('Failed to create customer: $e');
//     }
//   }
// }
