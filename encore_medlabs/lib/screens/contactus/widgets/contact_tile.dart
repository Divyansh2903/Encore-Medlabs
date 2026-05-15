import 'package:auto_size_text/auto_size_text.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class ContactTile extends StatelessWidget {
  final String title;
  final String asset;
  final VoidCallback onTap;
  const ContactTile(
      {super.key,
      required this.title,
      required this.asset,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(10)),
        child: InkWell(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.all(ScreenUtil().setSp(2)),
            height: ScreenUtil().screenHeight * 0.09,
            width: ScreenUtil().screenWidth * 0.22,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    spreadRadius: 1,
                    blurRadius: 25,
                    offset: const Offset(-6, 6))
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Lottie.asset(
                  "assets/lottie/$asset.json",
                  frameRate: FrameRate(30),
                  height: ScreenUtil().setHeight(40),
                  width: ScreenUtil().setWidth(40),
                ),
                const Spacer(),
                AutoSizeText(
                  title,
                  maxLines: 1,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(15)),
                ),
                const Spacer()
              ],
            ),
          ),
        ),
      ),
    );
  }
}
