import 'dart:io';

import 'package:bullionprod/screen/JewelleryTryOnScreen.dart';
import 'package:bullionprod/screen/RateCalculator.dart';
import 'package:bullionprod/screen/SplashScreen.dart';
import 'package:bullionprod/screen/contactus.dart';
import 'package:bullionprod/screen/home.dart';
import 'package:bullionprod/screen/home1.dart';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:bullionprod/service/NetworkActivityTracker.dart';
import 'package:bullionprod/widget/server_loading_overlay.dart';

late SharedPreferences prefs;

Future<void> main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  //FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  prefs = await SharedPreferences.getInstance();
  runApp(const MyApp());
}

// class MyHttpOverrides extends HttpOverrides {
//   @override
//   HttpClient createHttpClient(SecurityContext? context) {
//     return super.createHttpClient(context)
//       ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
//   }
// }
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
       home: const HomeScreen1(),

      builder: (context, child) {
        return Stack(
          fit: StackFit.expand,
          children: [
            if (child != null) child,
            ValueListenableBuilder<int>(
              valueListenable: NetworkActivityTracker.activeRequestCount,
              builder: (context, activeRequestCount, _) {
                if (activeRequestCount == 0) {
                  return const SizedBox.shrink();
                }
                return const Positioned.fill(
                  child: ServerLoadingOverlay(
                    message: 'Waiting for server response...',
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
