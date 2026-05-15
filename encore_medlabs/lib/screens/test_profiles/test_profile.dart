import 'package:auto_size_text/auto_size_text.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/screens/cart/add_to_cart_screen.dart';
import 'package:encore_medlabs/screens/cart/models/cart_model.dart';
import 'package:encore_medlabs/screens/cart/models/test_model.dart';
import 'package:encore_medlabs/utils/navigation.dart';
import 'package:encore_medlabs/utils/showSnackbar.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:encore_medlabs/widgets/back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';

class ProfileTestsPage extends StatefulWidget {
  final Map<String, dynamic> profile;

  ProfileTestsPage({required this.profile});

  @override
  State<ProfileTestsPage> createState() => _ProfileTestsPageState();
}

class _ProfileTestsPageState extends State<ProfileTestsPage> {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartModel>(context, listen: true);
    double testsHeightFactor = 0.5;
    bool inCart = cart.cartItems
        .any((test) => test.name == widget.profile['profileName']);
    print(inCart);

    // if (profile['tests'].length > 8) testsHeightFactor = 0.5;

    return Scaffold(
      backgroundColor: AppColors.homeBgColor,
      appBar: AppBar(
        toolbarHeight: ScreenUtil().setHeight(40),
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: false,
        leading: const SizedBox(
            height: 20,
            child: XBackButton(
              isBgVisible: true,
            )),
        title: Text(
          'Profiles',
          style: TextStyle(
            // fontWeight: FontWeight.bold,
            color: AppColors.textColorDark,
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(
                  Icons.shopping_cart,
                  color: AppColors.textColorDark,
                ), // Replace with your cart icon
                onPressed: () {
                  navigate(context, AddToCartScreen());
                },
              ),
              if (cart.cartItems.length >
                  0) // Add your logic to get the cart item count
                Positioned(
                  right: 4,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      cart.cartItems.length.toString(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            heightBox(context, 50),
            "${widget.profile['profileName']}"
                .text
                .xl2
                .color(AppColors.black)
                .bold
                .make(),
            heightBox(context, 20),
            "Report Time: ${widget.profile['reportTime']}:"
                .text
                .xl
                .color(Vx.gray600)
                .bold
                .make(),
            heightBox(context, 10),
            "Tests:".text.xl.color(Vx.gray600).bold.make(),
            heightBox(context, 10),
            SizedBox(
              height: ScreenUtil().screenHeight * testsHeightFactor,
              child: ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.profile['tests'].length,
                  itemBuilder: ((context, index) {
                    return Center(
                      child: "${widget.profile['tests'][index]}"
                          .text
                          .xl
                          .color(Vx.gray600)
                          .make(),
                    );
                  })),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AutoSizeText(
                  "Price:",
                  style: TextStyle(
                      fontSize: ScreenUtil().setSp(22),
                      fontFamily: 'Roboto',
                      color: Vx.gray600),
                ),
                widthBox(context, 10),
                AutoSizeText(
                  "Rs.${widget.profile['Price']}",
                  style: TextStyle(
                      fontSize: ScreenUtil().setSp(22),
                      fontFamily: 'Roboto',
                      color: Vx.red500),
                ),
                widthBox(context, 10),
                AutoSizeText(
                  "Rs.${int.parse(widget.profile['Price']) + 500}",
                  style: TextStyle(
                      decoration: TextDecoration.lineThrough,
                      fontSize: ScreenUtil().setSp(18),
                      fontFamily: 'Roboto',
                      color: const Color.fromRGBO(121, 121, 121, 1)),
                ),
              ],
            ),
            Spacer(
              flex: 2,
            ),
            GestureDetector(
              onTap: () {
                if (inCart) {
                  showSnackBar(context, "Item already in Cart");
                } else {
                  setState(() {
                    inCart = true;
                  });
                  final cart = Provider.of<CartModel>(context, listen: false);
                  cart.addToCart(Test(
                      name: widget.profile['profileName'],
                      specType: "NAN",
                      reportTime: widget.profile['reportTime'],
                      price: int.parse(widget.profile['Price'])));
                }
              },
              child: Align(
                alignment: Alignment.center,
                child: GlassmorphicContainer(
                  linearGradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primaryDark.withOpacity(0.6),
                      AppColors.primaryDark.withOpacity(0.7),
                      AppColors.primaryDark.withOpacity(0.8),
                      AppColors.primaryDark.withOpacity(0.9),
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
                      AppColors.primaryDark.withOpacity(0.6),
                      AppColors.primaryDark.withOpacity(0.7),
                    ],
                  ),
                  height: 40,
                  width: ScreenUtil().screenWidth * 0.4,
                  borderRadius: 10,
                  border: 2,
                  alignment: Alignment.center,
                  blur: 1,
                  child: inCart
                      ? Icon(
                          Icons.done,
                          color: Vx.white,
                        )
                      : Text(
                          "Add to cart",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18),
                        ),
                ),
              ),
            ),
            Spacer(
              flex: 1,
            ),
          ],
        ),
      ),
    );
  }
}
