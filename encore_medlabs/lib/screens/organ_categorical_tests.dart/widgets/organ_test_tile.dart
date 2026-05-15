import 'package:auto_size_text/auto_size_text.dart';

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

class OrganTestTile extends StatefulWidget {
  final String title;
  final String about;
  final String mrp;
  final String sp;
  final bool isCartTile;
  final VoidCallback? onAddToCart;
  final VoidCallback? onRemoveItem;

  const OrganTestTile({
    super.key,
    this.title = "Blood Group",
    this.about = "Nan",
    this.mrp = "999",
    this.sp = "499",
    this.isCartTile = false,
    this.onAddToCart,
    this.onRemoveItem,
  });

  @override
  State<OrganTestTile> createState() => _LabTestTileState();
}

class _LabTestTileState extends State<OrganTestTile> {
  void _showDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("About:"),
          content: Text(
            widget.about,
            style: TextStyle(
              fontFamily: 'Roboto',
              color: Color.fromRGBO(100, 100, 100, 1),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Close"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartModel>(context, listen: false);
    bool inCart = cart.cartItems.any((test) => test.name == widget.title);
    final size = MediaQuery.of(context).size;

    List<String> titleParts = widget.title.split(" ");

    return Center(
      child: GlassmorphicContainer(
        width: size.width,
        height: ScreenUtil().setHeight(120),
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
                  GestureDetector(
                    onTap: _showDialog,
                    child: Text(
                      widget.about,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontFamily: 'Roboto',
                          color: Color.fromRGBO(100, 100, 100, 1)),
                    ),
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
                        child: Icon(
                          inCart ? Icons.done : Ionicons.add_circle,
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
