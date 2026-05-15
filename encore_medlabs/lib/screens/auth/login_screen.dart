import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/constants/constants.dart';
import 'package:encore_medlabs/screens/auth/register_screen.dart';
import 'package:encore_medlabs/screens/home/home_screen.dart';
import 'package:encore_medlabs/services/firebase_auth_services.dart';
import 'package:encore_medlabs/utils/showSnackbar.dart';
import 'package:encore_medlabs/widgets/otp_field.dart';
import 'package:firebase_auth/firebase_auth.dart' as fire;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:provider/provider.dart';

import 'package:velocity_x/velocity_x.dart';

import '../../utils/navigation.dart';
import '../../utils/sizedbox.dart';
import '../../widgets/input_field_decoration.dart';
import '../../widgets/secondary_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  //Animation
  late final AnimationController _phoneFieldAnimationController =
      AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  );
  late final Animation<Offset> _phoneOffsetAnimation =
      Tween<Offset>(begin: const Offset(0, -2), end: const Offset(0, 0))
          .animate(CurvedAnimation(
    parent: _phoneFieldAnimationController,
    curve: Curves.elasticOut,
  ));

  //Text controllers
  final phoneNumberController = TextEditingController();
  String otp = '';

  //Auth
  final fire.FirebaseAuth auth = fire.FirebaseAuth.instance;
  String verify = '';

  isSmallDevice(Size size) {
    return size.height < 675;
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 500), () {
      repeatOnce();
    });
    // repeatOnce();
  }

  @override
  void dispose() {
    phoneNumberController.dispose();
    _phoneFieldAnimationController.dispose();
    super.dispose();
  }

  void repeatOnce() async {
    await _phoneFieldAnimationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.gradient,
          // color: Colors.black87,
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          resizeToAvoidBottomInset: true,
          body: Consumer<AuthProvider>(
            builder: (context, authModel, child) => SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                child: AnimatedContainer(
                  duration: const Duration(seconds: 1),
                  height: isSmallDevice(size)
                      ? size.height + size.height * .2
                      : size.height,
                  child: Column(
                    children: [
                      // 10.heightBox,
                      heightBox(context, 10),
                      SizedBox(
                        width: ScreenUtil().setWidth(80),
                        height: ScreenUtil().setHeight(80),
                        child: Image.asset(Constants.logo),
                      ).animate().slideY(
                          begin: -2,
                          curve: Curves.elasticOut,
                          delay: const Duration(milliseconds: 500),
                          duration: const Duration(milliseconds: 1500)),
                      heightBox(context, 20),
                      "Welcome to Encore Medlabs"
                          .text
                          .color(AppColors.black)
                          .bold
                          .xl2
                          .makeCentered(),
                      heightBox(context, 10),
                      "One Place to".text.white.xl2.make(),
                      heightBox(context, 5),
                      AnimatedTextKit(repeatForever: true, animatedTexts: [
                        TyperAnimatedText("Book Lab Tests",
                            speed: const Duration(milliseconds: 100),
                            textStyle: const TextStyle(
                                color: AppColors.primaryDark, fontSize: 22)),
                        TyperAnimatedText("Order Medicines",
                            speed: const Duration(milliseconds: 100),
                            textStyle: const TextStyle(
                                color: AppColors.primaryDark, fontSize: 22)),
                        TyperAnimatedText("Contact Doctors",
                            speed: const Duration(milliseconds: 100),
                            textStyle: const TextStyle(
                                color: AppColors.primaryDark, fontSize: 22))
                      ]).animate().fadeIn(duration: Duration(seconds: 1)),
                      heightBox(context, 60),
                      Expanded(
                          child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(60.0),
                          topRight: Radius.circular(60.0),
                        ),
                        child: GlassmorphicContainer(
                          width: ScreenUtil().screenWidth,
                          height: ScreenUtil().screenHeight,
                          border: 0,
                          blur: 2,
                          borderRadius: 0,
                          linearGradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color.fromRGBO(255, 255, 255, 0.8),
                              Color.fromRGBO(255, 255, 255, 0.3)
                            ],
                            // stops: [
                            //   0.1,
                            //   1,
                            // ]
                          ),
                          borderGradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color.fromRGBO(255, 255, 255, 1),
                              Color.fromRGBO(255, 242, 242, 1),
                            ],
                          ),
                          // decoration: const BoxDecoration(
                          //     color: Vx.gray100,
                          //     // gradient: AppColors.gradient,
                          //     borderRadius: BorderRadius.only(
                          //         topLeft: Radius.circular(60),
                          //         topRight: Radius.circular(60))),
                          child: authModel.isLoading
                              ? const Center(
                                  child: CircularProgressIndicator(
                                      color: AppColors.primaryDark),
                                )
                              : Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: ScreenUtil().setSp(30)),
                                  child: Column(
                                    // mainAxisAlignment: MainAxisAlignment.ce,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Spacer(),
                                      //testing
                                      AnimatedSwitcher(
                                        duration: const Duration(seconds: 1),
                                        transitionBuilder: (Widget child,
                                            Animation<double> animation) {
                                          final slideAnimation = Tween<Offset>(
                                            begin: Offset(-1.5, 0),
                                            end: Offset(0, 0),
                                          ).animate(CurvedAnimation(
                                              parent: animation,
                                              reverseCurve: Curves.elasticIn,
                                              curve: Curves.elasticOut));

                                          return SlideTransition(
                                              position: slideAnimation,
                                              child: child);
                                        },
                                        child: authModel.isOtpView
                                            ? stepOTP()
                                            : stepPhone(),
                                      ),

                                      // isOtpView ? stepOTP() : stepPhone(),
                                      // stepPhone(),

                                      // stepPhone(),
                                      const Spacer(),
                                      Center(
                                        child: SecondaryButton(
                                          height: ScreenUtil().setHeight(55),
                                          width: ScreenUtil().setWidth(200),
                                          text: authModel.isOtpView
                                              ? 'Submit'
                                              : 'Send OTP',
                                          bgColor: AppColors.buttonColor,
                                          onTap: () async {
                                            if (!authModel.isOtpView) {
                                              if (phoneNumberController
                                                      .text.length ==
                                                  10) {
                                                authModel.signInWithPhone(
                                                    context,
                                                    "+91 ${phoneNumberController.text.trim()}");
                                              } else {
                                                showSnackBar(context,
                                                    "Please enter a valid Phone Number");
                                              }
                                            }
                                            if (authModel.isOtpView) {
                                              verifyOtp(context, otp);
                                            }
                                            //   print("+91 ${phoneNumberController.text}");
                                            //   if (!isOtpView) {
                                            //     print("otp sent");
                                            //     await FirebaseAuth.instance
                                            //         .verifyPhoneNumber(
                                            //       phoneNumber:
                                            //           "+91 ${phoneNumberController.text}",
                                            //       verificationCompleted:
                                            //           (PhoneAuthCredential credential) {},
                                            //       verificationFailed:
                                            //           (FirebaseAuthException e) {},
                                            //       codeSent: (String verificationId,
                                            //           int? resendToken) {
                                            //         verify = verificationId;
                                            //         setState(() {
                                            //           isOtpView = !isOtpView;
                                            //         });
                                            //       },
                                            //       codeAutoRetrievalTimeout:
                                            //           (String verificationId) {},
                                            //     );
                                            //   }
                                            //   if (isOtpView) {
                                            //     try {
                                            //       PhoneAuthCredential credential =
                                            //           PhoneAuthProvider.credential(
                                            //               verificationId: verify,
                                            //               smsCode: otp);

                                            //       // Sign the user in (or link) with the credential
                                            //       await auth
                                            //           .signInWithCredential(credential);
                                            //       navigateRemove(context, HomeScreen());
                                            //     } catch (e) {
                                            //       showSnackBar(context, e.toString());
                                            //     }
                                            //   }
                                          },
                                        ),
                                      ),
                                      heightBox(context, 30),
                                      // Spacer(),

                                      const Spacer()
                                    ],
                                  ),
                                ),
                        ),
                      )),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void verifyOtp(BuildContext context, String userOtp) {
    final ap = Provider.of<AuthProvider>(context, listen: false);
    ap.verifyOtp(
        context: context,
        verificationId: ap.verify,
        userOtp: userOtp,
        onSuccess: () {
          //check user in db
          ap.checkExistingUser().then((value) async {
            if (value == true) {
              //existing user
              ap.getDataFromFirestore().then((value) => ap
                  .saveUserDataToSp()
                  .then((value) => ap.setSignIn().then((value) {
                        navigateRemove(context, const HomeScreen());
                      })));
            } else {
              //new user
              navigateRemove(context, const RegisterScreen());
            }
          });
        });
  }

  Widget stepPhone() {
    final ap = context.read<AuthProvider>();
    return SlideTransition(
      position: _phoneOffsetAnimation,
      child: Center(
        key: ValueKey(ap.isOtpView),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            "What's your number?"
                .text
                .size(28)
                .color(AppColors.textColorDark)
                .bold
                .make(),
            heightBox(context, 10),

            "We protect our community by making sure everyone here is real on the app"
                .text
                .xl
                .gray600
                .size(12)
                .make(),
            heightBox(context, 30),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    boxShadow: [AppColors.dropShadowdecoration],
                    color: Color.fromARGB(255, 255, 255, 255),
                    borderRadius: BorderRadius.circular(
                      Dimention.borderRadius,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Text(
                        "+",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryDark),
                      ),
                      5.widthBox,
                      const Text(
                        "91",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryDark),
                      ),
                    ],
                  ),
                ),
                widthBox(context, 20),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                        boxShadow: [AppColors.dropShadowdecoration]),
                    child: TextFormField(
                      controller: phoneNumberController,
                      keyboardType: TextInputType.phone,
                      maxLength: 10,
                      scrollPadding: EdgeInsets.only(
                          bottom: MediaQuery.of(context).viewInsets.bottom),
                      // controller: emailTextController,
                      style: const TextStyle(color: Colors.black87),
                      decoration:
                          xInputDecoration(hintText: 'Phone Number').copyWith(
                        counterText: "",
                        hintStyle: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryDark),
                      ),
                      onChanged: (value) {
                        if (value.length == 10) {
                          FocusScope.of(context).requestFocus(FocusNode());
                        } else if (value.isEmpty) {
                          FocusScope.of(context).requestFocus(FocusNode());
                        }
                      },
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Invalid Phone";
                        }
                        return null;
                      },
                    ),
                  ),
                ),
              ],
            ),
            // heightBox(context, 40),
          ],
        ),
      ),
    );
  }

  Widget stepOTP() {
    final ap = context.read<AuthProvider>();
    return Center(
      key: ValueKey(ap.isOtpView),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          "Enter OTP".text.size(28).color(AppColors.textColorDark).bold.make(),
          heightBox(context, 10),

          "Enter the text that you reeive by text to confirm your phone number"
              .text
              .xl
              .gray600
              .size(12)
              .make(),
          heightBox(context, 30),

          OTP(
            mainAxisAlignment: MainAxisAlignment.start,
            numberOfFields: 6,
            margin: EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(6)),
            filled: true,
            showCursor: false,
            cursorColor: AppColors.buttonColor,
            showFieldAsBox: true,
            hasCustomInputDecoration: true,
            decoration: xInputDecoration(hintText: "0").copyWith(
              counter: const Offstage(),
              hintStyle: const TextStyle(color: Vx.gray300),
            ),
            fillColor: AppColors.primaryDark.withOpacity(0.1),
            onSubmit: (value) {
              otp = value;
            },
          )

          // heightBox(context, 40),
        ],
      ),
    );
  }
}
