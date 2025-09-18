import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_snackbar.dart';
import 'package:rental_app/models/card_model.dart';
import 'package:rental_app/utils/app_images.dart';

class CardController extends GetxController {
  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController expiryDateController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController zipCodeController = TextEditingController();
  var cards = <CardModel>[].obs;
  var selectedCardIndex = (-1).obs;

  bool validateCardDetails() {
    String cardNumber = cardNumberController.text.replaceAll(' ', '');
    if (cardNumber.isEmpty ||
        cardNumber.length != 16 ||
        !RegExp(r'^[0-9]+$').hasMatch(cardNumber)) {
      showCustomSnackbar(
          'Error', 'Invalid card number. It should be 16 digits long.');
      return false;
    }

    String expiryDate = expiryDateController.text;
    if (expiryDate.isEmpty ||
        !RegExp(r'^(0[1-9]|1[0-2])\/([0-9]{2})$').hasMatch(expiryDate)) {
      showCustomSnackbar(
          'Error', 'Invalid expiry date. It should be in MM/YY format.');
      return false;
    }

    List<String> dateParts = expiryDate.split('/');
    int inputMonth = int.parse(dateParts[0]);
    int inputYear = int.parse(dateParts[1]);

    int currentYear = int.parse(DateTime.now().year.toString().substring(2));
    int currentMonth = DateTime.now().month;

    if (inputYear < currentYear ||
        (inputYear == currentYear && inputMonth < currentMonth)) {
      showCustomSnackbar(
          'Error', 'Card expiry date is invalid or in the past.');
      return false;
    }

    String cvv = cvvController.text;
    if (cvv.isEmpty ||
        (cvv.length != 3 && cvv.length != 4) ||
        !RegExp(r'^[0-9]+$').hasMatch(cvv)) {
      showCustomSnackbar(
          'Error', 'Invalid CVV. It should be 3 or 4 digits long.');
      return false;
    }

    return true;
  }

  void addCard() {
    if (validateCardDetails()) {
      if (countryController.text.isEmpty || zipCodeController.text.isEmpty) {
        showCustomSnackbar('Error', 'Please fill all fields');
      } else {
        CardModel card = CardModel(
          nameOnCard: 'hhh',
          cardNumber: cardNumberController.text.trim(),
          expiryDate: expiryDateController.text.trim(),
          cvv: cvvController.text.trim(),
          cardType: 'mastercard',
          cardTypeIcon: kMasterCardIcon,
        );
        cards.add(card);
        cardNumberController.clear();
        expiryDateController.clear();
        cvvController.clear();
        countryController.clear();
        zipCodeController.clear();
        Get.back();
      }
    }
  }
}
