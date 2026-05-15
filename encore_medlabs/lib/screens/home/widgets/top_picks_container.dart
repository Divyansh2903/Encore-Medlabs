import 'package:auto_size_text/auto_size_text.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/constants/constants.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:velocity_x/velocity_x.dart';

class TopPicksContainer extends StatelessWidget {
  const TopPicksContainer({
    super.key,
    this.onTap,
    required this.title,
    required this.tests,
    required this.price,
  });
  final void Function()? onTap;

  final String title;
  final int tests;
  final String price;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: onTap,
      child: GlassmorphicContainer(
        width: size.width * 0.4,
        height: size.height * 0.15,
        border: 2,
        blur: 2,
        borderRadius: Dimention.borderRadius * 2,
        linearGradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xffDEC886),
            const Color(0xffF5DDB2).withOpacity(0.9),
            const Color(0xffF5DDB2).withOpacity(0.8),
            const Color(0xffF5DDB2).withOpacity(0.7),
            const Color(0xffF5DDB2).withOpacity(0.6),
          ],
        ),
        borderGradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xffECCB85),
            Color(0xffECCB85),
            Color(0xffD9B367),
          ],
        ),
        margin: EdgeInsets.symmetric(
            horizontal: ScreenUtil().setSp(15),
            vertical: ScreenUtil().setSp(10)),
        child: Padding(
          padding: EdgeInsets.symmetric(
              vertical: ScreenUtil().setSp(7),
              horizontal: ScreenUtil().setSp(10)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: AutoSizeText(
                  title,
                  maxLines: 2,
                  minFontSize: 9,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textColorDark,
                    fontWeight: FontWeight.bold,
                    fontSize: ScreenUtil().setSp(13),
                  ),
                ),
              ),
              heightBox(context, 2),
              AutoSizeText(
                "$tests tests",
                maxLines: 1,
                minFontSize: 8,
                style: TextStyle(
                  color: Vx.gray600,
                  fontSize: ScreenUtil().setSp(10),
                ),
              ),
              AutoSizeText(
                "Rs $price",
                maxLines: 1,
                minFontSize: 10,
                style: TextStyle(
                    color: Vx.red500,
                    fontSize: ScreenUtil().setSp(14),
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
