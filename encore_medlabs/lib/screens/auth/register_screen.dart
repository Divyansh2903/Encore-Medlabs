import 'package:auto_size_text/auto_size_text.dart';
import 'package:encore_medlabs/models/user_model.dart';
import 'package:encore_medlabs/screens/home/home_screen.dart';
import 'package:encore_medlabs/services/firebase_auth_services.dart';
import 'package:encore_medlabs/utils/navigation.dart';
import 'package:encore_medlabs/utils/showSnackbar.dart';
import 'package:encore_medlabs/widgets/back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../constants/colors.dart';
import '../../utils/sizedbox.dart';
import '../../widgets/input_field_decoration.dart';
import '../../widgets/secondary_button.dart';

// ignore: constant_identifier_names
enum Gender { Male, Female }

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  isSmallDevice(Size size) {
    return size.height < 675;
  }

  bool isOtpView = false;
  bool isVerfied = true;

  //Text Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final dobController = TextEditingController();
  final addressController = TextEditingController();
  Gender selectedGender = Gender.Male;
  final phoneNumberController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    dobController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading =
        Provider.of<AuthProvider>(context, listen: true).isLoading;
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
          body: isLoading
              ? const Center(
                  child: CircularProgressIndicator(
                      color: AppColors.primaryLighter),
                )
              : SafeArea(
                  child: SingleChildScrollView(
                    child: SizedBox(
                      height: isSmallDevice(size)
                          ? size.height + size.height * .2
                          : size.height,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const XBackButton(),
                            const Spacer(
                              flex: 2,
                            ),

                            AnimatedSwitcher(
                                duration: const Duration(milliseconds: 500),
                                transitionBuilder: (Widget child,
                                    Animation<double> animation) {
                                  final slideAnimation = Tween<Offset>(
                                    begin: Offset(1.5, 0),
                                    end: Offset(0, 0),
                                  ).animate(CurvedAnimation(
                                      parent: animation,
                                      reverseCurve:
                                          Curves.fastLinearToSlowEaseIn,
                                      curve: Curves.linear));

                                  return SlideTransition(
                                      position: slideAnimation, child: child);
                                },
                                child: stepInfo()),

                            const Spacer(
                              flex: 2,
                            ),
                            Center(
                              child: SecondaryButton(
                                height: ScreenUtil().setHeight(55),
                                width: ScreenUtil().setWidth(200),
                                text: 'Submit',
                                bgColor: AppColors.buttonColor,
                                onTap: () => storeData(),
                              ),
                            ),
                            const Spacer(
                              flex: 2,
                            ),

                            // stepPhone(),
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

  void storeData() async {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        dobController.text.trim().isEmpty ||
        addressController.text.trim().isEmpty) {
      // Show a message indicating that all fields are required
      showSnackBar(context, "Please fill in all the required fields");
      return;
    }

    final ap = Provider.of<AuthProvider>(context, listen: false);
    UserModel userModel = UserModel(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        dob: dobController.text.trim(),
        gender: selectedGender == Gender.Male ? "Male" : "Female",
        address: addressController.text.trim(),
        phoneNumber: "",
        createdAt: "",
        uid: "");
    ap.saveUserDataToFirebase(
        context: context,
        userModel: userModel,
        onSuccess: () {
          //once data is saved , save it locally
          ap.saveUserDataToSp().then((value) => ap.setSignIn().then((value) {
                navigateRemove(context, HomeScreen());
              }));
        });
  }

  Widget stepInfo() {
    return Center(
      key: ValueKey(isOtpView),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          "Some Basic Information:"
              .text
              .size(28)
              .color(AppColors.textColorDark)
              .bold
              .make(),
          heightBox(context, 20),

          Container(
            decoration:
                BoxDecoration(boxShadow: [AppColors.dropShadowdecoration]),
            child: TextFormField(
              controller: nameController,
              scrollPadding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              // controller: emailTextController,
              style: const TextStyle(color: Colors.black87),
              decoration: xInputDecoration(hintText: 'NAME').copyWith(
                counterText: "",
                hintStyle: const TextStyle(color: AppColors.primaryDark),
              ),

              validator: (value) {
                if (value!.isEmpty) {
                  return "Invalid Name";
                }
                return null;
              },
            ),
          ),
          heightBox(context, 20),
          Container(
            decoration:
                BoxDecoration(boxShadow: [AppColors.dropShadowdecoration]),
            child: TextFormField(
              controller: emailController,
              scrollPadding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              // controller: emailTextController,
              style: const TextStyle(color: Colors.black87),
              decoration: xInputDecoration(hintText: 'EMAIL ID').copyWith(
                counterText: "",
                hintStyle: const TextStyle(color: AppColors.primaryDark),
              ),

              validator: (value) {
                if (value!.isEmpty) {
                  return "Invalid Email";
                }
                return null;
              },
            ),
          ),
          heightBox(context, 20),

          Container(
            decoration:
                BoxDecoration(boxShadow: [AppColors.dropShadowdecoration]),
            child: TextFormField(
              controller: dobController,
              scrollPadding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              // controller: emailTextController,
              style: const TextStyle(color: Colors.black87),
              decoration: xInputDecoration(hintText: 'AGE').copyWith(
                counterText: "",
                hintStyle: const TextStyle(color: AppColors.primaryDark),
              ),

              validator: (value) {
                if (value!.isEmpty) {
                  return "Invalid Date of Birth";
                }
                return null;
              },
            ),
          ),
          heightBox(context, 20),
          Row(
            children: [
              GestureDetector(
                onTap: () => setState(() {
                  selectedGender = Gender.Male;
                }),
                child: Container(
                  height: ScreenUtil().setHeight(40),
                  width: ScreenUtil().setWidth(100),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: selectedGender == Gender.Male
                        ? AppColors.primaryLighter
                        : Vx.white,
                    boxShadow: [AppColors.dropShadowdecoration],
                  ),
                  child: const AutoSizeText(
                    "Male",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    minFontSize: 15,
                    style: TextStyle(color: AppColors.textColorDark),
                  ),
                ),
              ),
              widthBox(context, 20),
              GestureDetector(
                onTap: () => setState(() {
                  selectedGender = Gender.Female;
                }),
                child: Container(
                  height: ScreenUtil().setHeight(40),
                  width: ScreenUtil().setWidth(100),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: selectedGender == Gender.Female
                        ? AppColors.primaryLighter
                        : Vx.white,
                    boxShadow: [AppColors.dropShadowdecoration],
                  ),
                  child: const AutoSizeText(
                    "Female",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    minFontSize: 15,
                    style: TextStyle(color: AppColors.textColorDark),
                  ),
                ),
              ),
            ],
          ),
          heightBox(context, 20),
          Container(
            decoration:
                BoxDecoration(boxShadow: [AppColors.dropShadowdecoration]),
            child: TextFormField(
              controller: addressController,
              minLines: 4,
              maxLines: 4,
              scrollPadding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              // controller: emailTextController,
              style: const TextStyle(color: Colors.black87),
              decoration: xInputDecoration(hintText: 'Address').copyWith(
                counterText: "",
                hintStyle: const TextStyle(color: AppColors.primaryDark),
              ),

              validator: (value) {
                if (value!.isEmpty) {
                  return "Invalid Address";
                }
                return null;
              },
            ),
          ),
          // heightBox(context, 40),
        ],
      ),
    );
  }
}
