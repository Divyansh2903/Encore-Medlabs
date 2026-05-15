import 'package:encore_medlabs/constants/colors.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class XBackButton extends StatelessWidget {
  const XBackButton({super.key, this.isBgVisible = false});
  final bool isBgVisible;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ScreenUtil().setWidth(40),
      height: ScreenUtil().setHeight(40),
      decoration: BoxDecoration(
        boxShadow: isBgVisible
            ? null
            : [
                BoxShadow(
                    color: AppColors.dropShadow.withOpacity(0.1),
                    spreadRadius: 2,
                    blurRadius: 15,
                    offset: const Offset(6, 8)),
              ],
        color: isBgVisible ? Colors.transparent : Colors.white,
        borderRadius: BorderRadius.circular(
          20,
        ),
      ),
      child: SizedBox(
        child: IconButton(
          onPressed: () => Navigator.pop(context),
          // icon: const Icon(
          //   MaterialIcons.arrow_back_ios,
          //   size: 30,
          //   color: AppColor.primaryDark,
          // ),
          icon: ImageIcon(
            const AssetImage("assets/images/back_icon.png"),
            size: ScreenUtil().setSp(40),
            color: AppColors.primaryDark,
          ),
        ),
      ),
    );
  }
}
