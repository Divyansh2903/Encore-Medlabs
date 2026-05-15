import 'package:auto_size_text/auto_size_text.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/constants/constants.dart';
import 'package:encore_medlabs/services/firebase_auth_services.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:encore_medlabs/widgets/back_button.dart';
import 'package:encore_medlabs/widgets/input_field_decoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  double heightBox1 = 30;
  double heightBox2 = 10;
  double sidePadding = 30;
  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ap = Provider.of<AuthProvider>(context, listen: false);

    nameController.text = ap.userModel.name;
    phoneController.text = ap.userModel.phoneNumber;
    ageController.text = ap.userModel.dob;
    emailController.text = ap.userModel.email;
    String gender = ap.userModel.gender;
    print(gender);
    List<String> nameParts = ap.userModel.name.split(" ");
    bool isDoubleInitial = nameParts.length > 1;
    return Scaffold(
      backgroundColor: AppColors.homeBgColor,
      appBar: AppBar(
        toolbarHeight: ScreenUtil().setHeight(40),
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: false,
        leading: const SizedBox(
            height: 20,
            child: XBackButton(
              isBgVisible: true,
            )),
        title: const Text(
          'Profile',
          style: TextStyle(
            // fontWeight: FontWeight.bold,
            color: AppColors.textColorDark,
          ),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            heightBox(context, 20),
            Center(
              child: Container(
                width: ScreenUtil().setWidth(160),
                height: ScreenUtil().setHeight(160),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white,
                    width: 4,
                  ),
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(
                    10,
                  ),
                ),
                child: Center(
                    child: Text(
                  isDoubleInitial
                      ? nameParts[0][0] + nameParts[1][0]
                      : nameParts[0][0],
                  style: const TextStyle(
                      color: AppColors.primaryDark, fontSize: 50),
                )),
              ),
            ),
            heightBox(context, 20),
            ClipRRect(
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    heightBox(context, heightBox1),
                    "Basic Information"
                        .text
                        .color(AppColors.primaryDark)
                        .xl2
                        .make()
                        .pSymmetric(h: sidePadding),
                    heightBox(context, heightBox2),
                    const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 30,
                        ),
                        child: AutoSizeText(
                          "You can change your name,phone number,email and address.",
                          maxLines: 2,
                          style: TextStyle(fontFamily: 'Roboto'),
                        )),
                    heightBox(context, heightBox1),
                    "NAME".text.make().pSymmetric(
                          h: sidePadding,
                        ),
                    heightBox(context, heightBox2),
                    Container(
                        decoration: BoxDecoration(
                            boxShadow: [AppColors.dropShadowdecoration]),
                        child: TextField(
                          controller: nameController,
                          enabled: false,
                          style:
                              const TextStyle(color: AppColors.textColorDark),
                          decoration: xInputDecoration(hintText: '').copyWith(
                            hintStyle: const TextStyle(
                                fontWeight: FontWeight.bold, color: Vx.gray400),
                          ),
                        )).pSymmetric(h: 30),
                    heightBox(context, heightBox1),
                    "AGE".text.make().pSymmetric(h: sidePadding),
                    heightBox(context, heightBox2),
                    Container(
                        height: ScreenUtil().setHeight(45),
                        width: ScreenUtil().setWidth(40),
                        decoration: BoxDecoration(
                            boxShadow: [AppColors.dropShadowdecoration]),
                        child: TextField(
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          maxLength: 2,
                          onChanged: (value) {
                            if (value.length == 2) {
                              FocusScope.of(context).nextFocus();
                            }
                          },
                          controller: ageController,
                          enabled: false,
                          style:
                              const TextStyle(color: AppColors.textColorDark),
                          decoration: xInputDecoration(hintText: 'dd').copyWith(
                            contentPadding:
                                const EdgeInsets.symmetric(horizontal: 10),
                            hintStyle: const TextStyle(
                                fontWeight: FontWeight.bold, color: Vx.gray400),
                            counter: const Offstage(),
                          ),
                        )).pOnly(left: 30),
                    heightBox(context, heightBox1),
                    "GENDER".text.make().pSymmetric(
                          h: sidePadding,
                        ),
                    heightBox(context, heightBox2),
                    Row(
                      children: [
                        Container(
                          height: ScreenUtil().setHeight(30),
                          width: ScreenUtil().setWidth(80),
                          alignment: Alignment.center,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: gender == "Male"
                                ? AppColors.primaryDark
                                : Vx.white,
                            boxShadow: [AppColors.dropShadowdecoration],
                          ),
                          child: const AutoSizeText(
                            "Male",
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            minFontSize: 5,
                            style: TextStyle(color: Vx.white),
                          ),
                        ).pOnly(left: 30),
                        widthBox(context, 20),
                        Container(
                          height: ScreenUtil().setHeight(30),
                          width: ScreenUtil().setWidth(80),
                          alignment: Alignment.center,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: gender == "Female"
                                ? AppColors.primaryDark
                                : AppColors.primaryLighter,
                            boxShadow: [AppColors.dropShadowdecoration],
                          ),
                          child: const AutoSizeText(
                            "Female",
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            minFontSize: 5,
                            style: TextStyle(color: Vx.white),
                          ),
                        ),
                        widthBox(context, 20),
                        Container(
                          height: ScreenUtil().setHeight(30),
                          width: ScreenUtil().setWidth(80),
                          alignment: Alignment.center,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: gender == "Others"
                                ? AppColors.primaryDark
                                : AppColors.primaryLighter,
                            boxShadow: [AppColors.dropShadowdecoration],
                          ),
                          child: const AutoSizeText(
                            "Non binary",
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            minFontSize: 5,
                            style: TextStyle(color: Vx.white),
                          ),
                        ),
                      ],
                    ),
                    heightBox(context, heightBox1),
                    "PHONE NO.".text.make().pSymmetric(h: 30),
                    heightBox(context, heightBox2),
                    Row(
                      children: [
                        InkWell(
                          onTap: () {},
                          child: Container(
                            padding: const EdgeInsets.all(11.5),
                            decoration: BoxDecoration(
                              boxShadow: [AppColors.dropShadowdecoration],
                              color: const Color.fromARGB(255, 255, 255, 255),
                              borderRadius: BorderRadius.circular(
                                Dimention.borderRadius,
                              ),
                            ),
                            child: Row(
                              children: [
                                const Text(
                                  "IN",
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.textColorDark),
                                ),
                                3.widthBox,
                                const Text(
                                  "+91",
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.textColorDark),
                                ),
                                4.widthBox,
                                const Icon(
                                  Entypo.chevron_down,
                                  size: 20,
                                  color: AppColors.textColorDark,
                                ).pOnly(bottom: 3),
                              ],
                            ),
                          ),
                        ).pOnly(
                            left: sidePadding, right: ScreenUtil().setSp(20)),
                        Expanded(
                          child: Container(
                              // width: 40,

                              decoration: BoxDecoration(
                                  boxShadow: [AppColors.dropShadowdecoration]),
                              child: TextField(
                                controller: phoneController,
                                enabled: false,
                                style: const TextStyle(
                                    color: AppColors.textColorDark),
                                decoration:
                                    xInputDecoration(hintText: '').copyWith(
                                  hintStyle: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Vx.gray400),
                                ),
                              )).pOnly(right: ScreenUtil().setSp(30)),
                        ),
                      ],
                    ),
                    heightBox(context, heightBox1),
                    "EMAIL ID".text.make().pSymmetric(h: sidePadding),
                    heightBox(context, heightBox2),
                    Container(
                        // width: 40,

                        decoration: BoxDecoration(
                            boxShadow: [AppColors.dropShadowdecoration]),
                        child: TextField(
                          controller: emailController,
                          enabled: false,
                          style:
                              const TextStyle(color: AppColors.textColorDark),
                          decoration: xInputDecoration(hintText: '').copyWith(
                            hintStyle: const TextStyle(
                                fontWeight: FontWeight.bold, color: Vx.gray400),
                          ),
                        )).pSymmetric(h: sidePadding),
                    heightBox(context, 50),
                  ],
                ),
              ),
            )
          ],
        )),
      ),
    );
  }
}
