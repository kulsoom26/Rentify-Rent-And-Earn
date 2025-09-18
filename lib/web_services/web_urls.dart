class WebUrls extends _BaseUrl {
  WebUrls._();

  static const String kSignUpUrl = "${_BaseUrl._kBaseUrl}/auth/signup";
  static const String kSignInUrl = "${_BaseUrl._kBaseUrl}/auth/signin";
  static const String kSocialAuthUrl =
      "${_BaseUrl._kBaseUrl}/auth/social-account";
  static const String kForgotPasswordOTPUrl =
      "${_BaseUrl._kBaseUrl}/auth/forgotPassword/sendOTP";
  static const String kVerifyOTPUrl =
      "${_BaseUrl._kBaseUrl}/auth/forgotPassword/VerifyEmail";
  static const String kCreatePasswordUrl =
      "${_BaseUrl._kBaseUrl}/auth/createPassword";
  static const String kGetAllProductsUrl =
      "${_BaseUrl._kBaseUrl}/customer/product/view-all-products";
  static const String kGetSpecificProductUrl =
      "${_BaseUrl._kBaseUrl}/customer/product/view-product";
  static const String kSearchProductUrl =
      "${_BaseUrl._kBaseUrl}/customer/search";
  static const String kFilterProductsUrl =
      "${_BaseUrl._kBaseUrl}/customer/filter";
  static const String kSwitchRoleUrl =
      "${_BaseUrl._kBaseUrl}/customer/switch-role/renter";
  static const String kGetCustomerProfileUrl =
      "${_BaseUrl._kBaseUrl}/customer/profile/view-profile";
  static const String kGetRenterProfileUrl =
      "${_BaseUrl._kBaseUrl}/customer/renter-profile";
  static const String kUpdateCustomerProfileUrl =
      "${_BaseUrl._kBaseUrl}/customer/profile/update-profile";
  static const String kMyRequestsUrl =
      "${_BaseUrl._kBaseUrl}/customer/my-requests";
  static const String kBookingsUrl =
      "${_BaseUrl._kBaseUrl}/customer/bookings/get-bookings";
  static const String kUpdateBookingUrl =
      "${_BaseUrl._kBaseUrl}/customer/bookings/update-booking";
  static const String kAddRequest =
      "${_BaseUrl._kBaseUrl}/customer/request/add";
  static const String kToggleFavUrl =
      "${_BaseUrl._kBaseUrl}/customer/product/fav-product";
  static const String kGetFavProductsUrl =
      "${_BaseUrl._kBaseUrl}/customer/product/get-fav-product";
  static const String kAddReviewUrl =
      "${_BaseUrl._kBaseUrl}/customer/review/add";
  static const String kAddWantedItemUrl =
      "${_BaseUrl._kBaseUrl}/customer/product/add-wanted-item";
  static const String kGetWantedItemsUrl =
      "${_BaseUrl._kBaseUrl}/customer/product/get-wanted-items";
  static const String kSendTotalAmount =
      "${_BaseUrl._kBaseUrl}/customer/product/get-wanted-items";
  static const String kGetRenteeNotification =
      "${_BaseUrl._kBaseUrl}/customer/get-notifications";
  static const String kAddNotificationTokenUrl =
      "${_BaseUrl._kBaseUrl}/customer/add-notifications-token";
  static const String kCustomerGetWalletUrl =
      "${_BaseUrl._kBaseUrl}/customer/payment/get-wallet";
  static const String kCustomerTopUpWalletUrl =
      "${_BaseUrl._kBaseUrl}/customer/topupPaymentIntent";
  static const String kExtendBookingUrl =
      "${_BaseUrl._kBaseUrl}/customer/bookings";
  static const String kGetRequestCusstomerUrl =
      "${_BaseUrl._kBaseUrl}/customer/my-requests";
  static const String kDeleteAccountUrl =
      "${_BaseUrl._kBaseUrl}/customer/deactivate-account";
  static const String kAddReportUrl = "${_BaseUrl._kBaseUrl}/customer/products";

  //Renter URLs
  static const String kGetAllRenterProductsUrl =
      "${_BaseUrl._kBaseUrl}/renter/product/my-products";
  static const String kAddProductUrl =
      "${_BaseUrl._kBaseUrl}/renter/product/add";
  static const String kUpdateProductUrl =
      "${_BaseUrl._kBaseUrl}/renter/product/update-product";
  static const String kDeleteProductUrl =
      "${_BaseUrl._kBaseUrl}/renter/product/delete-product";
  static const String kGetSingleProductUrl =
      "${_BaseUrl._kBaseUrl}/customer/product/view-product";
  static const String kGetUserByIDUrl =
      "${_BaseUrl._kBaseUrl}/renter/rentee-profile";
  static const String kGetAllWantedItemsUrl =
      "${_BaseUrl._kBaseUrl}/renter/product/get-wanted-items";
  static const String kAddCustomerSupportUrl =
      "${_BaseUrl._kBaseUrl}/customer/support";
  static const String kGetRequestUrl =
      "${_BaseUrl._kBaseUrl}/renter/my-requests";
  static const String kGetBookingsUrl =
      "${_BaseUrl._kBaseUrl}/renter/bookings/get-bookings";
  static const String kUpdateRequestUrl =
      "${_BaseUrl._kBaseUrl}/renter/request/update";
  static const String kAcceptRequestUrl =
      "${_BaseUrl._kBaseUrl}/renter/requests";
  static const String kRenterUpdateBookingUrl =
      "${_BaseUrl._kBaseUrl}/renter/bookings/update-booking";
  static const String kRenterTopUpWalletUrl =
      "${_BaseUrl._kBaseUrl}/renter/topupPaymentIntent";
  static const String kRenterGetWalletUrl =
      "${_BaseUrl._kBaseUrl}/renter/payment/get-wallet";
  static const String kRenterExtensionRequestsUrl =
      "${_BaseUrl._kBaseUrl}/renter/booking-extensions";
  static const String kAddReviewRenterUrl =
      "${_BaseUrl._kBaseUrl}/renter/review/add";

  /////////////////////// ADMIN /////////////////////////////////
  static const String kGetAdminAllProducts =
      "${_BaseUrl._kBaseUrl}/admin/product/view-all-products";

  static const String kUpdateProduct =
      "${_BaseUrl._kBaseUrl}/admin/product/status-product";

  static const String kGetAllUsers =
      "${_BaseUrl._kBaseUrl}/admin/user/view-users";

  static const String kSuspendUser =
      "${_BaseUrl._kBaseUrl}/admin/user/update-user/";

  static const String kSearchProducts = "${_BaseUrl._kBaseUrl}/admin/search";

  static const String kGetBookings =
      "${_BaseUrl._kBaseUrl}/admin/bookings/get-bookings";

  static const String kGetAdminNotification =
      "${_BaseUrl._kBaseUrl}/admin/get-noifications";
  static const String kViewAllReportsUrl =
      "${_BaseUrl._kBaseUrl}/admin/products/reports";
  static const String kViewReportDetailsUrl =
      "${_BaseUrl._kBaseUrl}/admin/products/reports";
  static const String kUpdateReportUrl =
      "${_BaseUrl._kBaseUrl}/admin/products/reports";
  static const String kDeleteProductAdminUrl =
      "${_BaseUrl._kBaseUrl}/admin/products";

  /////////////General routes
  static const String kGetAllProductsGeneralUrl =
      "${_BaseUrl._kBaseUrl}/general/product/view-all-products";
  static const String kGetSpecificProductGeneralUrl =
      "${_BaseUrl._kBaseUrl}/general/product/view-product";
  static const String kSearchProductGeneralUrl =
      "${_BaseUrl._kBaseUrl}/general/search";
  static const String kFilterProductsGeneralUrl =
      "${_BaseUrl._kBaseUrl}/general/filter";
  static const String kGetNotificationsIdUrl =
      "${_BaseUrl._kBaseUrl}/general/users";
}

abstract class _BaseUrl {
  // static const String _kBaseUrl = 'http://16.170.63.182:8000';

  static const String _kBaseUrl = 'https://backend.rentifyworld.com';
}
