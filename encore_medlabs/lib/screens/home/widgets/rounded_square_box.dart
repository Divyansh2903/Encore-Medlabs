import 'package:auto_size_text/auto_size_text.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glassmorphism/glassmorphism.dart';

class RoundedSquareBox extends StatelessWidget {
  const RoundedSquareBox(
      {super.key,
      required this.asset,
      required this.title,
      this.backgroundColor = AppColors.boxBackgroundColor,
      required this.onPressed});
  final String asset;
  final String title;
  final Color backgroundColor;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return InkWell(
      onTap: onPressed,
      child: GlassmorphicContainer(
        alignment: Alignment.center,
        width: ScreenUtil().setWidth(95),
        height: ScreenUtil().setHeight(95),
        border: 3,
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
            // Color(0xffF5DDB2).withOpacity(0.5),
            // Color(0xffF5DDB2).withOpacity(0.4),
            // Color(0xffF5DDB2).withOpacity(0.3),
          ],
        ),
        borderGradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xffECCB85), // Slightly darker color
            Color(0xffECCB85), // Slightly darker color
            Color(0xffD9B367), // Light color
          ],
        ),
        margin: const EdgeInsets.symmetric(
          horizontal: 10,
        ),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/$asset.png',
                fit: BoxFit.cover,
                width: size.width * 0.09,
                height: size.height * 0.05,
              ),
              AutoSizeText(
                title,
                maxLines: 1,
                style: const TextStyle(
                  // fontSize: 14,
                  color: Colors.blueGrey,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
