import 'package:get/get.dart';
import 'package:rental_app/screens/admin_end/admin_notifications/admin_notification_screen.dart';
import 'package:rental_app/screens/admin_end/chat/all_chats_screen.dart';
import 'package:rental_app/screens/admin_end/chat/chat_screen.dart';
import 'package:rental_app/screens/admin_end/dashboard_screen/dashboard_screen.dart';
import 'package:rental_app/screens/admin_end/personal_details/select_location_screen.dart';
import 'package:rental_app/screens/auth/forgot_password_screen.dart';
import 'package:rental_app/screens/auth/login_screen.dart';
import 'package:rental_app/screens/auth/register_screen.dart';
import 'package:rental_app/screens/admin_end/booking_management/booking_details_screen.dart';
import 'package:rental_app/screens/admin_end/booking_management/booking_management_screen.dart';
import 'package:rental_app/screens/admin_end/home/home_screen.dart';
import 'package:rental_app/screens/admin_end/listing/listing_screen.dart';
import 'package:rental_app/screens/admin_end/listing/product_detail_screen.dart';
import 'package:rental_app/screens/auth/terms_condition.dart';
import 'package:rental_app/screens/onbaording/onboarding_screen.dart';
import 'package:rental_app/screens/admin_end/personal_details/personal_details_screen.dart';
import 'package:rental_app/screens/admin_end/personal_details/verify_identity_screen.dart';
import 'package:rental_app/screens/admin_end/user_management/user_detail_screen.dart';
import 'package:rental_app/screens/admin_end/user_management/user_management_screen.dart';
import 'package:rental_app/screens/rentee_end/booking/booking_done_screen.dart';
import 'package:rental_app/screens/rentee_end/booking/extend_booking.dart';
import 'package:rental_app/screens/rentee_end/customer_support/customer_support_screen.dart';
import 'package:rental_app/screens/rentee_end/directions/direction_screen.dart';
import 'package:rental_app/screens/rentee_end/earning/payout_history_rentee.dart';
import 'package:rental_app/screens/rentee_end/rental_contract/confirm_booking_screen.dart';
import 'package:rental_app/screens/rentee_end/rental_contract/payment_success_screen.dart';
import 'package:rental_app/screens/rentee_end/rental_contract/rental_contract_screen.dart';
import 'package:rental_app/screens/rentee_end/rental_contract/rental_terms_and_conditions_screen.dart';
import 'package:rental_app/screens/rentee_end/rentee_bottom_bar/rentee_bottom_bar_screen.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/favourite_products_screen.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/filter_screen.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/rentee_home_screen.dart';
import 'package:rental_app/screens/rentee_end/rentee_home/renter_detail/renter_detail_screen.dart';
import 'package:rental_app/screens/rentee_end/rentee_notifications/rentee_notifications_screen.dart';
import 'package:rental_app/screens/rentee_end/rentee_profile/cookies_screen.dart';
import 'package:rental_app/screens/rentee_end/rentee_profile/edit_profile_screen.dart';
import 'package:rental_app/screens/rentee_end/rentee_profile/privacy_screen.dart';
import 'package:rental_app/screens/rentee_end/rentee_profile/rentee_profile_screen.dart';
import 'package:rental_app/screens/rentee_end/rentee_profile/terms_screen.dart';
import 'package:rental_app/screens/rentee_end/return_item/return_item_screen.dart';
import 'package:rental_app/screens/rentee_end/search/category_product_search_screen.dart';
import 'package:rental_app/screens/rentee_end/search/search_screen.dart';
import 'package:rental_app/screens/rentee_end/single_product_detail/single_product_detail_screen.dart';
import 'package:rental_app/screens/rentee_end/wanted_item/wanted_item_request_screen.dart';
import 'package:rental_app/screens/renter_end/earning/earnings_screen.dart';
import 'package:rental_app/screens/renter_end/earning/payout_history_screen.dart';
import 'package:rental_app/screens/renter_end/edit_item/edit_item_screen.dart';
import 'package:rental_app/screens/renter_end/my_products/my_products_screen.dart';
import 'package:rental_app/screens/renter_end/my_products/products_filter_screen.dart';
import 'package:rental_app/screens/renter_end/new_item/add_new_item_screen.dart';
import 'package:rental_app/screens/renter_end/rentee_detail/rentee_detail_screen.dart';
import 'package:rental_app/screens/renter_end/rentee_detail/rentee_detail_screen2.dart';
import 'package:rental_app/screens/renter_end/renter_bookings/confirm_booking_screen.dart';
import 'package:rental_app/screens/renter_end/renter_bookings/release_screen.dart';
import 'package:rental_app/screens/renter_end/renter_bookings/renter_end_contract_screen.dart';
import 'package:rental_app/screens/renter_end/renter_bookings/request_return_screen.dart';
import 'package:rental_app/screens/renter_end/renter_bottom_bar/renter_bottom_bar_screen.dart';
import 'package:rental_app/screens/renter_end/renter_profile/renter_profile_screen.dart';
import 'package:rental_app/screens/renter_end/wanted_item/wanted_item_screen.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/screen_bindings.dart';

class RouteGenerator {
  static List<GetPage> getPages() {
    return [
      GetPage(
        name: kOnBoardingScreenRoute,
        page: () => const OnboardingScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kLoginScreenRoute,
        page: () => const LoginScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kRegisterScreenRoute,
        page: () => const RegisterScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
          name: kPersonalDetailsScreenRoute,
          page: () => const PersonalDetailsScreen(),
          binding: ScreenBindings()),
      GetPage(
        name: kVerifyIdentityScreenRoute,
        page: () => const VerifyIdentityScreen(),
        binding: ScreenBindings(),
      ),
      
      GetPage(
        name: kHomeScreenRoute,
        page: () => const HomeScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kUserManagementScreenRoute,
        page: () => const UserManagementScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kListingScreenRoute,
        page: () => ListingScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kBookingManagementScreenRoute,
        page: () => BookingManagementScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kUserDetailScreenRoute,
        page: () => UserDetailScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kProductDetailScreenRoute,
        page: () => const ProductDetailScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kBookingDetailScreenRoute,
        page: () => const BookingDetailsScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kAllChatsScreenRoute,
        page: () => const AllChatsScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kChatDetailScreenRoute,
        page: () => const ChatDetailScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kAdminNotificationsScreenRoute,
        page: () => const AdminNotificationScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kRenteeBottomBarScreenRoute,
        page: () => const RenteeBottomBarScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kRenteeHomeScreenRoute,
        page: () => const RenteeHomeScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kFilterScreenRoute,
        page: () => FilterScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kSingleProductDetailScreenRoute,
        page: () => const SingleProductDetailScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kSearchScreenRoute,
        page: () => SearchScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kCategoryProductSearchScreenRoute,
        page: () => CategoryProductSearchScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kRenterDetailScreenRoute,
        page: () => const RenterDetailScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kRenteeNotificationsScreenRoute,
        page: () => const RenteeNotificationsScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kRenteeProfileScreenRoute,
        page: () => const RenteeProfileScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kWantedItemReqScreenRoute,
        page: () => WantedItemRequestScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kRentalContractScreenRoute,
        page: () => const RentalContractScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kRentalContractScreenRoute2,
        page: () => const RentalContractScreen2(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kTermsAndConditionsScreenRoute,
        page: () => const TermsAndConditionsScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kConfirmBookingScreenRoute,
        page: () => const ConfirmBookingScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kPaymentSuccessScreenRoute,
        page: () => const PaymentSuccessScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kReturnItemScreenRoute,
        page: () => const ReturnItemScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kCustomerSupportScreenRoute,
        page: () => const CustomerSupportScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kRenterBottomBarScreenRoute,
        page: () => const RenterBottomBarScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kRenteeDetailScreenRoute,
        page: () => RenteeDetailScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kRenteeDetailScreenRoute2,
        page: () => RenteeDetailScreen2(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kRenterProfileScreenRoute,
        page: () => RenterProfileScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kProductsFilterScreenRoute,
        page: () => ProductsFilterScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kAddNewItemScreenRoute,
        page: () => const AddNewItemScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kEditItemScreenRoute,
        page: () => const EditItemScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kWantedItemScreenRoute,
        page: () => WantedItemScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kPayoutHistoryScreenRoute,
        page: () => PayoutHistoryScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kPayoutHistoryScreenRoute1,
        page: () => PayoutHistoryScreen2(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kRenterConfirmBookingScreenRoute,
        page: () => const RenterConfirmBookingScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kReleaseScreenRoute,
        page: () => const ReleaseScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kReturnRequestScreenRoute,
        page: () => const RequestReturnScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kForgotPasswordScreenRoute,
        page: () => const ForgotPasswordScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kAdminDashboardScreenRoute,
        page: () => const DashboardScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kEditProfileScreenRoute,
        page: () => const EditProfileScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kSelectLocationScreenRoute,
        page: () => SelectLocationScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kFavProductsScreenRoute,
        page: () => const FavouriteProductsScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kWalletScreenRoute,
        page: () =>  EarningsScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kExtendBookingScreenRoute,
        page: () => const ExtendBookingScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kDirectionsScreenRoute,
        page: () =>  const DirectionsScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kTermsScreenRoute,
        page: () =>  const TermsConditionsScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kCookiesScreenRoute,
        page: () => const CookiesScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kPrivacyScreenRoute,
        page: () =>  const PrivacyPolicyScreen(),
        binding: ScreenBindings(),
      ),
       GetPage(
        name: kBookingDoneScreenRoute,
        page: () =>  const RentalStartedScreen(isCustomer: true,),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kEULARoute,
        page: () =>  const EULAScreen(),
        binding: ScreenBindings(),
      ),
      GetPage(
        name: kMyProductsScreenRoute,
        page: () =>   MyProductsScreen(),
        binding: ScreenBindings(),
      ),
    ];
  }
}
