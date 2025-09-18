import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/models/booking_extension_model.dart';
import 'package:rental_app/models/booking_model.dart';
import 'package:rental_app/screens/rentee_end/booking/booking_done_screen.dart';
import 'package:rental_app/screens/renter_end/earning/controller/earnings_controller.dart';
import 'package:rental_app/screens/renter_end/renter_bottom_bar/controller/renter_bottom_bar_controller.dart';
import 'package:rental_app/screens/renter_end/renter_home/controller/renter_home_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:rental_app/web_services/booking_services.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../custom_widgets/custom_snackbar.dart';
import '../../../../models/request_model.dart';
import '../../../../models/user_model.dart';
import '../../../../utils/image_picker_service.dart';
import '../../../../web_services/rentee_services.dart';
import '../../../../web_services/request_services.dart';

class RenterBookingsController extends GetxController {
  final upcomingRequests = <RequestModelRenter>[].obs;
  final extensionRequests = <BookingExtensionModel>[].obs;
  final activeBookings = <BookingRenterModel>[].obs;
  final pastBookings = <BookingRenterModel>[].obs;

  final filteredBookings1 = <RequestModelRenter>[].obs;
  final filteredBookings = <BookingRenterModel>[].obs;
  final filteredBookings2 = <BookingExtensionModel>[].obs;

  final isUpcomingSelected = true.obs;
  final isExtensionSelected = false.obs;
  final isActiveSelected = false.obs;
  var isLoading = false.obs;
  var isLoadingReview = false.obs;
  final BookingServices _service = BookingServices();
  final RequestProductServices _service1 = RequestProductServices();
  final RenteeServices _service2 = RenteeServices();
  final ImagePickerService _pickerService = ImagePickerService();
  var isAgree = false.obs;
  var isAgree2 = false.obs;
  var isLoadingRequests = false.obs;
  var isLoadingBookings = false.obs;
  var isLoadingExtensionRequests = false.obs;

  Future<void> getRequests() async {
    try {
      isLoadingRequests(true);
      var result = await _service1.getUserRequests();
      upcomingRequests.assignAll(result);
      filteredBookings1.assignAll(upcomingRequests);
      isLoadingRequests(false);
    } catch (error) {
      isLoadingRequests(false);
      log(error.toString());
    }
  }

  Future<void> getExtensionRequests() async {
    try {
      isLoadingExtensionRequests(true);
      var result = await _service1.getBookingExtensions();
      extensionRequests.assignAll(result);
      filteredBookings2.assignAll(extensionRequests);
      isLoadingExtensionRequests(false);
    } catch (error) {
      isLoadingExtensionRequests(false);
      log(error.toString());
    }
  }

  Future<void> getBookings() async {
    try {
      isLoadingBookings(true);
      var result = await _service.getUserBookings();
      var bookings = <BookingRenterModel>[];
      bookings.assignAll(result);
      activeBookings
          .assignAll(bookings.where((b) => b.status != 'completed').toList());
      pastBookings
          .assignAll(bookings.where((b) => b.status == 'completed').toList());
      filteredBookings
          .assignAll(isActiveSelected.value ? activeBookings : pastBookings);
      isLoadingBookings(false);
    } catch (error) {
      isLoadingBookings(false);
      log(error.toString());
    }
  }

  @override
  void onInit() async {
    super.onInit();
    await getRequests();
    await getExtensionRequests();
    await getBookings();
  }

  Future<void> updateBooking(String bookingId, String status) async {
    try {
      isLoading(true);
      bool isDeclined = await _service.updateBooking(
        bookingId: bookingId,
        status: status,
        role: "renter"
      );

      if (isDeclined) {
        filteredBookings.clear();
        activeBookings.clear();
        pastBookings.clear();
        await getBookings();
        Get.close(1);
        showCustomSnackbar("Booking Updated",
            "Your release request has been sent to the rentee.",
            backgroundColor: Colors.green);
        isLoading(false);
      }
    } catch (e) {
      isLoading(false);
      log('Error updating booking: $e');
      showCustomSnackbar(
        "Error",
        e.toString(),
      );
    }
  }

  Future<void> declineRequest(String requestId) async {
    try {
      RenterHomeController cont = Get.put(RenterHomeController());
      isLoading(true);
      bool isDeclined = await _service1.updateRequest(
        requestId: requestId,
        status: 'rejected',
      );

      if (isDeclined) {
        upcomingRequests.clear();
        filteredBookings1.clear();
        await getRequests();
        cont.upcomingRequests.clear();

        await cont.getRequests();
        isLoading(false);
        showCustomSnackbar(
            "Request Declined", "The request has been successfully declined.",
            backgroundColor: Colors.green);
      }
    } catch (e) {
      isLoading(false);
      log('Error declining request: $e');
      showCustomSnackbar(
        "Error",
        e.toString(),
      );
    }
  }

  Future<void> confirmBooking(
      String requestId, BuildContext context, double rent) async {
    try {
      RenterHomeController cont = Get.put(RenterHomeController());
      EarningsController cont1 = Get.put(EarningsController());
      isLoading(true);
      // List<String> firebaseImageUrls = [];

      // for (String imagePath in uploadImages) {
      //   String? imageUrl =
      //       await _pickerService.uploadImageToFirebase(imagePath);
      //   if (imageUrl != null) {
      //     firebaseImageUrls.add(imageUrl);
      //   }
      // }
      bool isAccepted = await RequestProductServices().acceptRequest(
        requestId: requestId,
        signatureRenter: '',
        productImageBefore: [],
      );

      if (isAccepted) {
        upcomingRequests.clear();
        filteredBookings1.clear();
        filteredBookings.clear();
        activeBookings.clear();
        pastBookings.clear();
        await getRequests();
        await getBookings();
        cont.upcomingRequests.clear();
        await cont.getRequests();
        cont.fetchWalletData();
        cont1.walletHistory.clear();
        cont1.fetchWalletData();
        isLoading(false);
        showCustomSnackbar(
            "Request Accepted", "The request has been successfully accepted.",
            backgroundColor: Colors.green);
        Get.close(1);
      }
    } catch (e) {
      isLoading(false);
      log('Error accepting request: $e');
      if (e
          .toString()
          .contains("Customer has less amount then the given request rent")) {
        Get.close(1);
      }
      if (e
          .toString()
          .contains("Renter has less amount then the given request rent")) {
        showDialog(
          context: context,
          builder: (_) {
            return AlertDialog(
              backgroundColor: kWhiteColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              title: Text(
                'Insufficient Balance',
                textAlign: TextAlign.center,
                style: AppStyles.blackTextStyle().copyWith(fontSize: 20.sp),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'You need to top up your wallet before accepting this request.'
                    'A minimum balance of ${rent * 0.1} is required to ensure smooth transactions and security compliance.',
                    textAlign: TextAlign.justify,
                    style: AppStyles.darkGreyTextStyle(),
                  ),
                ],
              ),
              actions: [
                CustomButton(
                  title: 'Top Up Now',
                  onTap: () {
                    print("TESTINGS");
                    RenterBottomBarController cont =
                        Get.put(RenterBottomBarController());

                    cont.currentIndex.value = 3;
                    Get.close(2);
                  },
                ),
                SizedBox(
                  height: getHeight(20),
                ),
                RichText(
                  textAlign: TextAlign.justify,
                  text: TextSpan(
                    style: AppStyles.greyTextStyle().copyWith(
                        color: Colors.grey,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500),
                    children: [
                      TextSpan(
                          text: "*Platform Fee: ",
                          style: AppStyles.interTextStyle()
                              .copyWith(color: kRedColor)),
                      const TextSpan(text: " is scheduled to end on "),
                      const TextSpan(
                          text: ". Would you like to extend your booking?"),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      } else {
        showCustomSnackbar("Error", e.toString());
      }
    }
  }

 

  Future<void> startBooking(
      String requestId, BuildContext context,String status, bool isBefore, bool isDamaged, BookingRenterModel booking) async {
    try {
      RenterHomeController cont = Get.put(RenterHomeController());
      EarningsController cont1 = Get.put(EarningsController());
      isLoading(true);
      List<String> firebaseImageUrls = [];

      for (String imagePath in uploadImages) {
        String? imageUrl =
            await _pickerService.uploadImageToFirebase(imagePath);
        if (imageUrl != null) {
          firebaseImageUrls.add(imageUrl);
        }
      }
      
      bool isAccepted = await _service.updateBooking(
        bookingId: requestId,
        status: status,
        role: "renter",
        signatureRenter: signController.text.trim(),
        productImageBeforeRenter: isBefore ? firebaseImageUrls : null,
        productImageAfterRenter: !isBefore ? firebaseImageUrls : null,
        isDamaged: isDamaged ? isDamaged : false,
      );
      

      if (isAccepted) {
        upcomingRequests.clear();
        filteredBookings1.clear();
        filteredBookings.clear();
        activeBookings.clear();
        pastBookings.clear();
        await getRequests();
        await getBookings();
        cont.upcomingRequests.clear();
        await cont.getRequests();
        cont.fetchWalletData();
        cont1.walletHistory.clear();
        cont1.fetchWalletData();
        isLoading(false);
        uploadImages.clear();
        if(isDamaged){
          Get.back();
          showCustomSnackbar("Item Damaged", "Rental period ended by the renter, please discuss the damage with the rentee");
          Get.toNamed(kChatDetailScreenRoute,
                                        arguments: {
                                          'id': booking.customerData[0]['_id'] ,
                                          'name': booking.customerData[0]['name'],
                                          'imageUrl': booking.customerData[0]['profilePicture'],
                                        });
          return;
        }
        if(isBefore){
          Get.to(() =>
                              const RentalStartedScreen(isCustomer: false));
        }else{
          Get.back();
          showCustomSnackbar("Success", "Rental period ended by the renter, please wait for rentee to end", backgroundColor: Colors.green);
        }
        
        // showCustomSnackbar(
        //     "Success", "Booking Started successfully",
        //     backgroundColor: Colors.green);
        // Get.close(1);
      }
    } catch (e) {
      isLoading(false);
      log('Error accepting request: $e');
       
        showCustomSnackbar("Error", e.toString());
    
    }
  }

  void showUpcomingBookings() {
    isUpcomingSelected.value = true;
    isActiveSelected.value = false;
    isExtensionSelected.value = false;
    filteredBookings1.assignAll(upcomingRequests);
  }

  void showExtensionBookings() {
    isExtensionSelected.value = true;
    isUpcomingSelected.value = false;
    isActiveSelected.value = false;

    filteredBookings2.assignAll(extensionRequests);
  }

  void showActiveBookings() {
    isUpcomingSelected.value = false;
    isActiveSelected.value = true;
    isExtensionSelected.value = false;
    filteredBookings.assignAll(activeBookings);
  }

  void showPastBookings() {
    isUpcomingSelected.value = false;
    isActiveSelected.value = false;
    isExtensionSelected.value = false;
    filteredBookings.assignAll(pastBookings);
  }

  void searchByName(String query) {
    final sourceList = isActiveSelected.value ? activeBookings : pastBookings;

    if (query.isEmpty) {
      isUpcomingSelected.value
          ? filteredBookings1.assignAll(upcomingRequests)
          : isExtensionSelected.value
              ? filteredBookings2.assignAll(extensionRequests)
              : filteredBookings.assignAll(sourceList);
    } else {
      isUpcomingSelected.value
          ? filteredBookings1.assignAll(upcomingRequests
              .where((booking) => booking.productData[0]["name"]
                  .toLowerCase()
                  .contains(query.toLowerCase()))
              .toList())
          : isExtensionSelected.value
              ? filteredBookings2.assignAll(
                  extensionRequests.where((booking) {
                    final productName = booking.product?.name;
                    if (productName == null) return false;
                    return productName
                        .toLowerCase()
                        .contains(query.toLowerCase());
                  }).toList(),
                )
              : filteredBookings.assignAll(sourceList
                  .where((booking) => booking.productData[0]["name"]
                      .toLowerCase()
                      .contains(query.toLowerCase()))
                  .toList());
    }
  }

  RxList<String> uploadImages = <String>[].obs;

  Future<void> changeImage() async {
    try {
      isLoading(true);
      String? imagePath = await ImagePickerService().pickImageFromGallery();
      if (imagePath != null) {
        uploadImages.add(imagePath);
        log("Local file path added: $imagePath");
      } else {
        log("No image selected from the gallery.");
      }
    } catch (e) {
      log("Error picking image from gallery: $e");
    } finally {
      isLoading(false);
    }
  }

  Future<void> pickCamera() async {
    try {
      isLoading(true);
      String? imagePath = await ImagePickerService().pickImageFromCamera();
      if (imagePath != null) {
        uploadImages.add(imagePath);
        log("Local file path added: $imagePath");
      } else {
        log("No image selected from the camera.");
      }
    } catch (e) {
      log("Error picking image from camera: $e");
    } finally {
      isLoading(false);
    }
  }

  void removeImage(int index) {
    uploadImages.removeAt(index);
  }

  final TextEditingController signController = TextEditingController();
  final TextEditingController renterNameController = TextEditingController();
  Future<void> getProfile() async {
    var result = await _service2.getProfile();

    if (result is UserModel) {
      renterNameController.text = result.name;
      return;
    }
    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }

  Future<void> addComment({required Map<String, dynamic> body}) async {
    try {
      isLoadingReview.value = true;

      await _service.addReview(reviewData: body);

      await getBookings();
      isLoadingReview(false);
      Get.close(1);
      showCustomSnackbar('Success', 'Review added successfully',
          backgroundColor: Colors.green);
    } catch (e) {
      isLoadingReview(false);
      Get.close(1);

      String errorMessage = e.toString();
      if (errorMessage.contains('Exception:')) {
        errorMessage = errorMessage.split('Exception:').last.trim();
      }

      showCustomSnackbar('Error', errorMessage);
    }
  }

  var isDeclineExt = false.obs;
  var isAcceptExt = false.obs;

  Future<void> declineExtRequest(String requestId) async {
    try {
      isDeclineExt(true);
      bool isDeclined = await _service1.declineBookingExtension(
        requestId,
      );

      if (isDeclined) {
        extensionRequests.clear();
        filteredBookings2.clear();
        await getExtensionRequests();
        isDeclineExt(false);
        showCustomSnackbar(
            "Request Declined", "The request has been successfully declined.",
            backgroundColor: Colors.green);
      }
    } catch (e) {
      isDeclineExt(false);
      log('Error declining request: $e');
      showCustomSnackbar(
        "Error",
        e.toString(),
      );
    }
  }

  Future<void> acceptExtRequest(
      String requestId, BuildContext context, double rent) async {
    try {
      List<String> uploadedUrls = [];
      for (String localPath in uploadImages) {
        String? imageUrl =
            await ImagePickerService().uploadImageToFirebase(localPath);
        if (imageUrl != null) {
          uploadedUrls.add(imageUrl);
        }
      }

      RenterHomeController cont = Get.put(RenterHomeController());
      EarningsController cont1 = Get.put(EarningsController());
      isAcceptExt(true);
      bool isDeclined = await _service1.acceptBookingExtension(
        requestId,
      );

      if (isDeclined) {
        extensionRequests.clear();
        filteredBookings2.clear();
        await getExtensionRequests();
        isAcceptExt(false);
        cont.fetchWalletData();
        cont1.walletHistory.clear();
        cont1.fetchWalletData();
        showCustomSnackbar(
            "Request Accepted", "The request has been successfully accepted.",
            backgroundColor: Colors.green);
      }
    } catch (e) {
      isAcceptExt(false);
      log('Error accepting request: $e');
      if (e
          .toString()
          .contains("Renter has less amount then the given request rent")) {
        showDialog(
          barrierDismissible: true,
          context: context,
          builder: (context) {
            return WillPopScope(
              onWillPop: () async => false,
              child: AlertDialog(
                backgroundColor: kWhiteColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                title: Text(
                  'Insufficient Balance',
                  textAlign: TextAlign.center,
                  style: AppStyles.blackTextStyle().copyWith(fontSize: 20.sp),
                ),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'You need to top up your wallet before accepting this request.'
                      'A minimum balance of ${rent * 0.1} is required...',
                      textAlign: TextAlign.justify,
                      style: AppStyles.darkGreyTextStyle(),
                    ),
                  ],
                ),
                actions: [
                  CustomButton(
                    title: 'Top Up Now',
                    onTap: () {
                      print("TESTINGS");
                      RenterBottomBarController cont =
                          Get.put(RenterBottomBarController());

                      cont.currentIndex.value = 3;
                      Get.close(3);
                    },
                  ),
                  SizedBox(
                    height: getHeight(20),
                  ),
                  RichText(
                    textAlign: TextAlign.justify,
                    text: TextSpan(
                      style: AppStyles.greyTextStyle().copyWith(
                          color: Colors.grey,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500),
                      children: [
                        TextSpan(
                            text: "*Platform Fee: ",
                            style: AppStyles.interTextStyle()
                                .copyWith(color: kRedColor)),
                        const TextSpan(text: " is scheduled to end on "),
                        const TextSpan(
                            text: ". Would you like to extend your booking?"),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      } else {
        showCustomSnackbar("Error", e.toString());
      }
    }
  }
}
