import 'package:auto_size_text/auto_size_text.dart';

import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glassmorphism/glassmorphism.dart';
import '../../../constants/constants.dart';

class DoctorTile extends StatelessWidget {
  final String name;
  final String number;
  final String desig;
  final String imgKey;
  final String mrp;
  final String sp;

  const DoctorTile(
      {super.key,
      this.name = "Dr.Abscs Singh",
      this.number = "7879761222",
      this.desig = "doctor",
      this.mrp = "999",
      required this.imgKey,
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
                  name,
                  maxLines: 1,
                  style: const TextStyle(
                      color: AppColors.primaryDark,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                heightBox(context, 10),
                AutoSizeText(
                  "($desig)",
                  style: TextStyle(
                      fontSize: ScreenUtil().setSp(17),
                      fontFamily: 'Roboto',
                      color: AppColors.black),
                ),
                heightBox(context, 10),
                // Row(
                //   children: [
                //     AutoSizeText(
                //       "Rs.$sp",
                //       style: TextStyle(
                //           fontSize: ScreenUtil().setSp(16),
                //           fontFamily: 'Roboto',
                //           color: Vx.red500),
                //     ),
                //     widthBox(context, 10),
                //     AutoSizeText(
                //       "Rs.$mrp",
                //       style: TextStyle(
                //           decoration: TextDecoration.lineThrough,
                //           fontSize: ScreenUtil().setSp(12),
                //           fontFamily: 'Roboto',
                //           color: const Color.fromRGBO(121, 121, 121, 1)),
                //     ),
                //   ],
                // ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(10)),
              child: CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage("assets/images/$imgKey.png")),
            ),
          ]),
        ),
      ),
    );
  }
}
