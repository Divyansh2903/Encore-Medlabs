import 'package:auto_size_text/auto_size_text.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:velocity_x/velocity_x.dart';

class LongContainer extends StatelessWidget {
  const LongContainer({
    super.key,
    this.onTap,
    required this.width,
    required this.height,
    required this.asset,
    required this.title,
    required this.subtitle,
  });
  final void Function()? onTap;
  final double width;
  final double height;
  final String asset;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 10,
                offset: const Offset(-6, 6))
          ],
        ),
        child: GlassmorphicContainer(
          width: width,
          height: height,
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
          margin: const EdgeInsets.all(10),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Image.asset(
                    'assets/images/$asset.png',
                    height: 100,
                    width: 160,
                    fit: BoxFit.fitHeight,
                  ),
                ),
                Flexible(
                  flex: 2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: AppColors.textColorDark,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(
                        height: 2,
                      ),
                      AutoSizeText(
                        subtitle,
                        maxLines: 2,
                        style: const TextStyle(
                          color: Vx.gray700,
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
