import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../../constants/colors.dart';

class ApptourView extends StatelessWidget {
  final String text;
  final String imgLink;
  const ApptourView({super.key, required this.text, required this.imgLink});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(color: Colors.white),
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                50.heightBox,
                Image.network(
                  imgLink,
                  // height: MediaQuery.of(context).size.height * 0.4,
                  height: ScreenUtil().screenHeight * 0.3,
                ),
                // 30.heightBox,
                AutoSizeText(
                  text,
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textColorDark,
                  ),
                ),
                Container(
                  height: ScreenUtil().screenHeight * 0.45,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
