import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/constants/constants.dart';
import 'package:encore_medlabs/screens/medicine/widgets/medicine_tile.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:encore_medlabs/widgets/back_button.dart';
import 'package:encore_medlabs/widgets/input_field_decoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:lottie/lottie.dart';

class MedicineShopScreen extends StatefulWidget {
  const MedicineShopScreen({super.key});

  @override
  State<MedicineShopScreen> createState() => _MedicineShopScreenState();
}

class _MedicineShopScreenState extends State<MedicineShopScreen> {
  bool isMedUp = false;
  @override
  Widget build(BuildContext context) {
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
          'Medicines',
          style: TextStyle(
            // fontWeight: FontWeight.bold,
            color: AppColors.textColorDark,
          ),
        ),
      ),
      body: Column(
        children: [
          heightBox(context, 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(30)),
            child: !isMedUp
                ? Container()
                : GlassmorphicContainer(
                    width: ScreenUtil().screenWidth,
                    height: ScreenUtil().setHeight(45),
                    border: 1,
                    blur: 2,
                    borderRadius: Dimention.borderRadius * 2,
                    linearGradient: LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.white.withOpacity(0.9),
                        Colors.white.withOpacity(0.8),
                        Colors.white.withOpacity(0.7),
                      ],
                      // stops: [
                      //   0.1,
                      //   1,
                      // ]
                    ),
                    borderGradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        const Color(0xFFffffff).withOpacity(1),
                        const Color((0xFFFFFFFF)).withOpacity(1),
                      ],
                    ),
                    child: TextField(
                      decoration: xInputDecoration(hintText: "Search").copyWith(
                          // fillColor: Colors.transparent,
                          filled: false,
                          prefixIcon: const Icon(
                            Ionicons.search,
                            color: AppColors.primaryDark,
                          ),
                          hintStyle: const TextStyle(
                              fontSize: 18, color: AppColors.primaryDark),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                          )),
                    ),
                  ),
          ),
          heightBox(context, 20),
          !isMedUp
              ? Lottie.asset(
                  "assets/lottie/comingsoon.json",
                  frameRate: FrameRate(60),
                )
              : Expanded(
                  child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: ScreenUtil().setSp(15)),
                      child: ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: 20,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                const MedicineTile(),
                                heightBox(context, 20),
                              ],
                            );
                          })),
                )
        ],
      ),
    );
  }
}
