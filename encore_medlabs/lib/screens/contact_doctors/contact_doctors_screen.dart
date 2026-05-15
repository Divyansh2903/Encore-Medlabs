import 'package:auto_size_text/auto_size_text.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/screens/contact_doctors/widgets/doctor_tile.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:encore_medlabs/widgets/back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class ContaactDoctorScreen extends StatelessWidget {
  const ContaactDoctorScreen({super.key});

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
          'Doctors',
          style: TextStyle(
            // fontWeight: FontWeight.bold,
            color: AppColors.textColorDark,
          ),
        ),
      ),
      body: Column(
        children: [
          heightBox(context, 20),
          Lottie.asset(
            "assets/lottie/doctors.json",
            frameRate: FrameRate(60),
            height: ScreenUtil().screenHeight * 0.35,
            width: ScreenUtil().screenWidth,
          ),
          heightBox(context, 10),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(20)),
            child: const AutoSizeText(
              "Connect with our speacilised doctors",
              minFontSize: 17,
              maxLines: 3,
            ),
          ),
          heightBox(context, 20),
          Expanded(
            child: Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(20)),
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    const DoctorTile(
                      name: "Dr. Sujeet Kumar Bharti",
                      desig: "Director",
                      imgKey: "sujeet",
                    ),
                    heightBox(context, 20),
                    const DoctorTile(
                      name: "Dr. Kirti Priya",
                      desig: "Head",
                      imgKey: "kirti",
                    ),
                    heightBox(context, 20),
                    const DoctorTile(
                      name: "Dr. Amit",
                      desig: "MD Medicine",
                      imgKey: "amit",
                    ),
                    heightBox(context, 20),
                    const DoctorTile(
                      name: "Dr. Kannu Priya",
                      desig: "Pediatrician",
                      imgKey: "kannu",
                    ),
                    heightBox(context, 20),
                    const DoctorTile(
                      name: "Dr. Pallavi",
                      desig: "Dietician",
                      imgKey: "pallavi",
                    ),
                    heightBox(context, 20),
                    const DoctorTile(
                      name: "Dr. Vimal",
                      desig: "Pediatrician",
                      imgKey: "vimal",
                    ),
                  ],
                )),
          )
        ],
      ),
    );
  }
}
