import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class XTextButton extends StatelessWidget {
  const XTextButton({
    super.key,
    required this.iconData,
    required this.text,
    this.onPressed,
  });

  final IconData iconData;
  final String text;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: ListTile(
        leading: Icon(
          iconData,
          color: Colors.white,
          size: ScreenUtil().setSp(22),
        ),
        title: AutoSizeText(
          text,
          maxLines: 1,
          style:
              TextStyle(color: Colors.white, fontSize: ScreenUtil().setSp(20)),
        ),
      ),
    );
  }
}
