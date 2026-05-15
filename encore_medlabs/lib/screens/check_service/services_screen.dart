import 'package:auto_size_text/auto_size_text.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/screens/lab_tests/lab_test_screen.dart';
import 'package:encore_medlabs/utils/navigation.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:encore_medlabs/widgets/back_button.dart';
import 'package:encore_medlabs/widgets/input_field_decoration.dart';
import 'package:encore_medlabs/widgets/secondary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import 'package:velocity_x/velocity_x.dart';

class ServiceCheckScreen extends StatefulWidget {
  const ServiceCheckScreen({super.key});

  @override
  State<ServiceCheckScreen> createState() => _ServiceCheckScreenState();
}

class _ServiceCheckScreenState extends State<ServiceCheckScreen> {
  bool isAvailable = true;
  bool isChecked = false;
  String pincode = "";
  final _pincodeController = TextEditingController();
  isSmallDevice(Size size) {
    return size.height < 675;
  }

  @override
  void dispose() {
    _pincodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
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
          'Services',
          style: TextStyle(
            // fontWeight: FontWeight.bold,
            color: AppColors.textColorDark,
          ),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: isSmallDevice(size)
              ? const AlwaysScrollableScrollPhysics()
              : const ClampingScrollPhysics(
                  parent: NeverScrollableScrollPhysics()),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              heightBox(context, 20),
              Lottie.asset(
                "assets/lottie/services.json",
                frameRate: FrameRate(60),
                height: ScreenUtil().screenHeight * 0.35,
                width: ScreenUtil().screenWidth,
              ),
              heightBox(context, 20),
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(20)),
                child: const AutoSizeText(
                  "Please enter your pincode and check availability of service in your area",
                  minFontSize: 20,
                  maxLines: 3,
                ),
              ),
              heightBox(context, 20),
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(20)),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                            boxShadow: [AppColors.dropShadowdecoration]),
                        child: TextFormField(
                          controller: _pincodeController,
                          keyboardType: TextInputType.number,
                          maxLength: 6,
                          scrollPadding: EdgeInsets.only(
                              bottom: MediaQuery.of(context).viewInsets.bottom),
                          // controller: emailTextController,
                          style: const TextStyle(color: Colors.black87),
                          decoration: xInputDecoration(
                                  hintText: 'Enter Delivery Pincode')
                              .copyWith(
                            counterText: "",
                            hintStyle: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryDark),
                          ),
                          onChanged: (value) {
                            if (value.length == 6) {
                              FocusScope.of(context).requestFocus(FocusNode());
                            } else if (value.isEmpty) {
                              FocusScope.of(context).requestFocus(FocusNode());
                            }
                          },
                        ),
                      ),
                    ),
                    widthBox(context, 20),
                    Container(
                      decoration: BoxDecoration(
                          boxShadow: [AppColors.dropShadowdecoration]),
                      child: SecondaryButton(
                        height: ScreenUtil().setHeight(46),
                        width: ScreenUtil().setWidth(110),
                        text: 'Check',
                        minValue: 18,
                        bgColor: AppColors.buttonColor,
                        onTap: () {
                          if (_pincodeController.value.toString().isNotEmpty) {
                            setState(() {
                              isChecked = true;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
              heightBox(context, 40),
              Visibility(
                visible: isChecked,
                child: AutoSizeText(
                  isAvailable
                      ? "Service is available on :"
                      : "Service is currently not available on :",
                  minFontSize: 18,
                  maxLines: 1,
                ),
              ),
              heightBox(context, 10),
              Visibility(
                visible: isChecked,
                child: AutoSizeText(
                  _pincodeController.text,
                  minFontSize: 22,
                  maxLines: 1,
                  style:
                      TextStyle(color: isAvailable ? Colors.green : Colors.red),
                ),
              ),
              heightBox(context, 30),
              Visibility(
                visible: isChecked,
                child: const AutoSizeText(
                  "Go ahead and book services",
                  minFontSize: 16,
                  maxLines: 1,
                  style: TextStyle(color: Vx.gray500),
                ),
              ),
              heightBox(context, 20),
              Visibility(
                visible: isChecked,
                child: Container(
                  decoration: BoxDecoration(
                      boxShadow: [AppColors.dropShadowdecoration]),
                  child: SecondaryButton(
                    height: ScreenUtil().setHeight(50),
                    width: ScreenUtil().setWidth(135),
                    text: 'Book Tests',
                    bgColor: AppColors.buttonColor,
                    minValue: 20,
                    onTap: () => navigate(context, const LabTestScreen()),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
