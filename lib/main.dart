import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rental_app/firebase_options.dart';
import 'package:rental_app/utils/app_strings.dart';
import 'package:rental_app/utils/app_theme.dart';
import 'package:rental_app/utils/notification_configuration.dart';
import 'package:rental_app/utils/route_generator.dart';
import 'package:rental_app/utils/screen_bindings.dart';
import 'package:rental_app/utils/session_management/session_management.dart';
import 'package:rental_app/utils/session_management/session_token_keys.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  Stripe.publishableKey = dotenv.env["STRIPE_PUBLISH_KEY"]!;
  await Stripe.instance.applySettings();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  NotificationConfiguration.initialize();

  // Determine initial route
  String initialRoute = await determineInitialRoute();

  runApp(MyApp(initialRoute: initialRoute));
}

Future<String> determineInitialRoute() async {
  final SessionManagement sessionManagement = SessionManagement();
  var isToken = await sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey);
  return isToken == '' ? kRenteeHomeScreenRoute :kRenteeBottomBarScreenRoute;
}

class MyApp extends StatelessWidget {
  final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, orientation, screenType) {
        return ScreenUtilInit(
          designSize: MediaQuery.sizeOf(context),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return GetMaterialApp(
              theme: buildTheme(Brightness.light),
              title: 'Rentify App',
              debugShowCheckedModeBanner: false,
              initialBinding: ScreenBindings(),
              initialRoute: initialRoute,
              getPages: RouteGenerator.getPages(),
              builder: (context, child) {
                return MediaQuery(
                  data: MediaQuery.of(context).copyWith(
                    textScaler: MediaQuery.of(context).textScaler.clamp(
                      minScaleFactor: 1.0,
                      maxScaleFactor: 1.0,
                    ),
                  ),
                  child: child!,
                );
              },
            );
          },
        );
      },
    );
  }
}
