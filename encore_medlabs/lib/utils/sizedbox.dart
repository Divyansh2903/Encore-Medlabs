import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget widthBox(BuildContext context, double width) {
  return SizedBox(width: ScreenUtil().setWidth(width));
}

Widget heightBox(BuildContext context, double height) {
  return SizedBox(height: ScreenUtil().setWidth(height));
}
