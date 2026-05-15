import 'dart:convert';

import 'package:dots_indicator/dots_indicator.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/screens/auth/login_screen.dart';
import 'package:encore_medlabs/screens/auth/widgets/app_tour_view.dart';
import 'package:encore_medlabs/screens/contactus/contact_us_screen.dart';
import 'package:encore_medlabs/screens/home/home_screen.dart';
import 'package:encore_medlabs/screens/lab_tests/lab_test_screen.dart';
import 'package:encore_medlabs/screens/presentation/presentation_screen.dart';
import 'package:encore_medlabs/services/firebase_auth_services.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../constants/constants.dart';
import '../../utils/navigation.dart';
import '../../utils/utils.dart';
import '../../widgets/secondary_button.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
//// Pre-cache all images
  Future<void> preCacheAssets(BuildContext context) async {
    final assetManifest = await rootBundle.loadString('AssetManifest.json');
    final assetPaths = Map<String, dynamic>.from(json.decode(assetManifest));
    final imagePaths = assetPaths.keys.where((String key) {
      return key.contains('assets/images/'); // Modify the path as needed
    });

    for (final path in imagePaths) {
      // ignore: use_build_context_synchronously
      await precacheImage(
        AssetImage(path),
        context,
      );
    }
  }

  List<Widget> pages = [
    const ApptourView(
        text: "Welcome to Encore Medlabs", imgLink: Constants.appTour1),
    const ApptourView(text: "Book tests at home", imgLink: Constants.appTour2),
    const ApptourView(
        text: "Get your medicines delivered at your doorsteps!",
        imgLink: Constants.appTour3),
  ];
  PageController? _pageController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();

    _pageController = PageController();
  }

  @override
  void dispose() {
    super.dispose();
    _pageController!.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ap = Provider.of<AuthProvider>(context, listen: false);
    preCacheAssets(context);
    return Scaffold(
      backgroundColor: AppColors.primaryLighter,
      body: Stack(
        children: [
          PageView.builder(
            itemBuilder: (
              BuildContext context,
              int index,
            ) =>
                pages[currentIndex],
            controller: _pageController,
            itemCount: pages.length,
            onPageChanged: (int index) {
              setState(() {
                currentIndex = index;
              });
            },
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(Dimention.padding),
              height: MediaQuery.of(context).size.height * 0.48,
              decoration: const BoxDecoration(
                gradient: AppColors.gradient,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(Dimention.borderRadius * 4),
                  topLeft: Radius.circular(Dimention.borderRadius * 4),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                            color: AppColors.dropShadow.withOpacity(0.05),
                            spreadRadius: 2,
                            blurRadius: 10,
                            offset: const Offset(6, 6)),
                      ],
                    ),
                    child: DotsIndicator(
                      dotsCount: pages.length,
                      position: currentIndex.toDouble(),
                      decorator: DotsDecorator(
                        activeSize: const Size(28, 9),
                        color: Colors.white,
                        activeColor: Colors.white,
                        activeShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                  ),
                  Text(
                    'Good ${Utils.greetingOfTheDay()}, User',
                    style: const TextStyle(
                        fontFamily: 'Pacifico',
                        fontSize: 24,
                        fontStyle: FontStyle.normal),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // const SizedBox(width: 16),
                      // const Spacer(),
                      SecondaryButton(
                        text: 'Get Started',
                        onTap: () async {
                          if (ap.isSignedIn == true) {
                            await ap.getDataFromSp().whenComplete(() {
                              navigateRemove(context, const HomeScreen());
                            });
                          } else {
                            navigateRemove(context, const LoginScreen());
                          }
                        },
                      ),
                      heightBox(context, 10),
                      SecondaryButton(
                        text: 'Support',
                        onTap: () async {
                          navigate(context, ContactUsSreen());
                        },
                      ),
                      heightBox(context, 10),
                      SecondaryButton(
                        text: 'Lab tests',
                        onTap: () async {
                          navigate(
                              context,
                              LabTestScreen(
                                isLogin: false,
                              ));
                        },
                      ),
                      heightBox(context, 10),
                      SecondaryButton(
                        text: 'Presentation',
                        onTap: () {
                          navigate(context, const PresentationScreen());
                        },
                      ),
                    ],
                  ),
                  // const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
