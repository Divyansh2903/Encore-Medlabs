import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/screens/cart/models/cart_model.dart';
import 'package:encore_medlabs/screens/cart/models/order_model.dart';
import 'package:encore_medlabs/screens/home/home_screen.dart';
import 'package:encore_medlabs/services/firebase_auth_services.dart';
import 'package:encore_medlabs/utils/navigation.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:encore_medlabs/widgets/back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';

class CheckoutOrderScreen extends StatefulWidget {
  final OrdersModel order;
  CheckoutOrderScreen({required this.order});

  @override
  State<CheckoutOrderScreen> createState() => _CheckoutOrderScreenState();
}

class _CheckoutOrderScreenState extends State<CheckoutOrderScreen> {
  bool isOrdered = false;
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartModel>(context, listen: false);
    final ap = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      // backgroundColor: AppColors.homeBgColor,
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: ScreenUtil().setHeight(40),
        // elevation: 0,
        backgroundColor: AppColors.primaryLighter,
        centerTitle: true,
        leading: const SizedBox(
            height: 20,
            child: XBackButton(
              isBgVisible: true,
            )),
        title: const Text(
          'Checkout',
          style: TextStyle(
            // fontWeight: FontWeight.bold,
            color: AppColors.textColorDark,
          ),
        ),
      ),
      body: isOrdered
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image(image: AssetImage("assets/images/orderdone.png")),
                  Container(
                    height: ScreenUtil().setHeight(50),
                    width: ScreenUtil().screenWidth * 0.35,
                    child: ElevatedButton(
                      onPressed: () {
                        navigateRemove(context, HomeScreen());
                      },
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all<Color>(AppColors
                            .primaryDark), // Replace with your desired color
                      ),
                      child: Text('Home',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: ScreenUtil().setSp(20))),
                    ),
                  ),
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: isLoading
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : Column(
                      children: [
                        Image(
                            image: AssetImage("assets/images/revieworder.png")),
                        Text(
                          'Review Your Order',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        // Display the order details here
                        // You can use order data to show the items, price, and other details

                        // Payment Option
                        ListTile(
                          title: Text('Payment Option'),
                          trailing: Text('Cash on Delivery'),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'Note: Minimum amount for free home collection is Rs.1000. If the total amount is less than 1000 , Rs.100 will charged as the collection fees.',
                            style: TextStyle(
                                color: Vx.gray600, fontWeight: FontWeight.bold),
                          ),
                        ),
                        Spacer(),
                        // Note

                        // Total Amount
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total Amount:',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              cart.finalAmount > 1000
                                  ? 'Rs. ${widget.order.totalAmount}'
                                  : 'Rs. ${int.parse(widget.order.totalAmount) + 100}',
                              style: TextStyle(fontSize: 18),
                            ),
                          ],
                        ),
                        heightBox(context, 40),
                        // Place Order Button
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: ScreenUtil().setHeight(50),
                              width: ScreenUtil().screenWidth * 0.35,
                              child: ElevatedButton(
                                onPressed: () {
                                  cart.clearCart();
                                  navigateRemove(context, HomeScreen());
                                },
                                style: ButtonStyle(
                                  backgroundColor:
                                      WidgetStateProperty.all<Color>(AppColors
                                          .primaryDark), // Replace with your desired color
                                ),
                                child: Text('Cancel',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: ScreenUtil().setSp(15))),
                              ),
                            ),
                            Container(
                              height: ScreenUtil().setHeight(50),
                              width: ScreenUtil().screenWidth * 0.35,
                              child: ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    isLoading = true;
                                  });
                                  ap.addOrder(widget.order, context, () {
                                    setState(() {
                                      isOrdered = true;
                                      cart.clearCart();
                                    });
                                  });
                                },
                                style: ButtonStyle(
                                  backgroundColor:
                                      WidgetStateProperty.all<Color>(AppColors
                                          .primaryDark), // Replace with your desired color
                                ),
                                child: Text('Place Order',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: ScreenUtil().setSp(15))),
                              ),
                            ),
                          ],
                        ),
                        heightBox(context, 40),
                      ],
                    ),
            ),
    );
  }
}
