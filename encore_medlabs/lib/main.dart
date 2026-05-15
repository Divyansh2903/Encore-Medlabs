import 'package:encore_medlabs/firebase_options.dart';
import 'package:encore_medlabs/screens/auth/splash_screen.dart';
import 'package:encore_medlabs/screens/cart/models/cart_model.dart';
import 'package:encore_medlabs/services/firebase_auth_services.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp])
      .then((value) => runApp(const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CartModel()),
      ],
      child: ScreenUtilInit(
          //Design size is of iPhone 15 Pro Max
          designSize: const Size(430, 932),
          builder: (context, child) {
            return const MaterialApp(
              debugShowCheckedModeBanner: false,
              // Testing
              home: SplashScreen(),
              // home: RegisterScreen(),

              //Main
              // home: const LandingScreen(),
              // theme: lightTheme,
              // darkTheme: darkTheme,
              // themeMode: ThemeMode.system,
              themeMode: ThemeMode.light,

              // routes: {
              // },
            );
          }),
    );
  }
}
