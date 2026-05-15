import 'package:auto_size_text/auto_size_text.dart';

// ignore: unused_import
import 'package:cached_network_image/cached_network_image.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:velocity_x/velocity_x.dart';
import '../../../constants/constants.dart';

class MedicineTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String mrp;
  final String sp;

  const MedicineTile(
      {super.key,
      this.title = "Paracetamol",
      this.subtitle = "MG",
      this.mrp = "999",
      this.sp = "499"});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Center(
      child: GlassmorphicContainer(
        width: size.width,
        height: ScreenUtil().setHeight(95),
        border: 3,
        blur: 2,
        borderRadius: Dimention.borderRadius * 2,
        linearGradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.8),
            Colors.white.withOpacity(0.8),
            Colors.white.withOpacity(0.9),
            Colors.white.withOpacity(0.9),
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
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoSizeText(
                  title,
                  maxLines: 1,
                  style: const TextStyle(
                      color: AppColors.primaryDark,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                heightBox(context, 5),
                AutoSizeText(
                  "($subtitle)",
                  style: TextStyle(
                      fontSize: ScreenUtil().setSp(12),
                      fontFamily: 'Roboto',
                      color: const Color.fromRGBO(121, 121, 121, 1)),
                ),
                heightBox(context, 8),
                Row(
                  children: [
                    AutoSizeText(
                      "Rs.$sp",
                      style: TextStyle(
                          fontSize: ScreenUtil().setSp(16),
                          fontFamily: 'Roboto',
                          color: Vx.red500),
                    ),
                    widthBox(context, 10),
                    AutoSizeText(
                      "Rs.$mrp",
                      style: TextStyle(
                          decoration: TextDecoration.lineThrough,
                          fontSize: ScreenUtil().setSp(12),
                          fontFamily: 'Roboto',
                          color: const Color.fromRGBO(121, 121, 121, 1)),
                    ),
                  ],
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                    child: Icon(
                  Ionicons.information_circle,
                  color: AppColors.textColorDark,
                  size: ScreenUtil().setSp(25),
                )),
                InkWell(
                    child: Icon(
                  Ionicons.cart_sharp,
                  color: AppColors.textColorDark,
                  size: ScreenUtil().setSp(25),
                )),
              ],
            )
          ]),
        ),
      ),
    );
  }
}
