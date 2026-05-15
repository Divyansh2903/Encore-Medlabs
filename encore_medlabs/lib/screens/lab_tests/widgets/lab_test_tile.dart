import 'package:auto_size_text/auto_size_text.dart';

// ignore: unused_import
import 'package:cached_network_image/cached_network_image.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/screens/cart/models/cart_model.dart';
import 'package:encore_medlabs/utils/showSnackbar.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';
import '../../../constants/constants.dart';

class LabTestTile extends StatefulWidget {
  final String specType;
  final String title;
  final String reportTime;
  final String mrp;
  final String sp;
  final bool isCartTile;
  final VoidCallback? onAddToCart;
  final VoidCallback? onRemoveItem;
  final bool isLogin;

  const LabTestTile(
      {super.key,
      this.specType = "Urine",
      this.title = "Blood Group",
      this.reportTime = "2 days",
      this.mrp = "999",
      this.sp = "499",
      this.isCartTile = false,
      this.onAddToCart,
      this.onRemoveItem,
      this.isLogin = true});

  @override
  State<LabTestTile> createState() => _LabTestTileState();
}

class _LabTestTileState extends State<LabTestTile> {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartModel>(context, listen: false);
    bool inCart = cart.cartItems.any((test) => test.name == widget.title);
    final size = MediaQuery.of(context).size;
    List<String> titleParts = widget.title.split(" ");

    return Center(
      child: GlassmorphicContainer(
        width: size.width,
        height: ScreenUtil().setHeight(130),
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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    child: Text(
                      widget.title,
                      // overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: AppColors.primaryDark,
                          fontSize: ScreenUtil()
                              .setSp(titleParts.length > 4 ? 14 : 16),
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  heightBox(context, 10),
                  AutoSizeText(
                    "Specimen Type :     ${widget.specType}",
                    maxLines: 1,
                    style: const TextStyle(
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.bold,
                        color: Color.fromRGBO(121, 121, 121, 1)),
                  ),
                  heightBox(context, 5),
                  AutoSizeText(
                    "Report availability :${widget.reportTime}",
                    maxLines: 1,
                    style: const TextStyle(
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.bold,
                        color: Color.fromRGBO(121, 121, 121, 1)),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      AutoSizeText(
                        "Rs.${widget.sp}",
                        style: TextStyle(
                            fontSize: ScreenUtil().setSp(15),
                            fontFamily: 'Roboto',
                            color: Vx.red500),
                      ),
                      widthBox(context, 10),
                      AutoSizeText(
                        "Rs.${widget.mrp}",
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
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                widget.isCartTile
                    ? InkWell(
                        onTap: () {
                          widget.onRemoveItem!();
                        },
                        child: Icon(
                          Ionicons.remove_circle_outline,
                          color: AppColors.textColorDark,
                          size: ScreenUtil().setSp(25),
                        ))
                    : InkWell(
                        onTap: () {
                          if (inCart) {
                            showSnackBar(context, "Item already in Cart");
                          } else {
                            setState(() {
                              inCart = true;
                            });
                            widget.onAddToCart!();
                          }
                        },
                        child: Visibility(
                          visible: widget.isLogin,
                          child: Icon(
                            inCart ? Icons.done : Ionicons.add_circle,
                            color: AppColors.textColorDark,
                            size: ScreenUtil().setSp(25),
                          ),
                        )),
              ],
            )
          ]),
        ),
      ),
    );
  }
}
