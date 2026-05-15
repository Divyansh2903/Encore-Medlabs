import 'package:encore_vendor_2/firebase_options.dart';
import 'package:encore_vendor_2/screens/banner_page.dart';
import 'package:encore_vendor_2/screens/vendor_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  String? token = await messaging.getToken();
  print("FCM Token: $token");
  await messaging.subscribeToTopic("vendor_orders");

  runApp(const MyApp());
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Handle the FCM message in the background here.
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Testing
      home: MyScreen(),
      //Main
      // home: const LandingScreen(),
      // theme: lightTheme,
      // darkTheme: darkTheme,
      // themeMode: ThemeMode.system,
      themeMode: ThemeMode.light,

      // routes: {
      // },
    );
  }
}
