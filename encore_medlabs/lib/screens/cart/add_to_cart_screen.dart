import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/screens/cart/checkout_screen.dart';
import 'package:encore_medlabs/screens/cart/models/cart_model.dart';
import 'package:encore_medlabs/screens/cart/models/order_model.dart';
import 'package:encore_medlabs/screens/cart/service/firebase_discount_service.dart';
import 'package:encore_medlabs/screens/lab_tests/widgets/lab_test_tile.dart';
import 'package:encore_medlabs/services/firebase_auth_services.dart';
import 'package:encore_medlabs/utils/navigation.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:encore_medlabs/widgets/back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class AddToCartScreen extends StatefulWidget {
  const AddToCartScreen({super.key});

  @override
  State<AddToCartScreen> createState() => _AddToCartScreenState();
}

class _AddToCartScreenState extends State<AddToCartScreen> {
  bool isLoading = false;
  Future<void> _fetchAndShowDiscountDialog() async {
    setState(() {
      isLoading = true;
    });
    final cart = Provider.of<CartModel>(context, listen: false);

    try {
      Map<String, dynamic> discountInfo =
          await FirebaseDiscountService.fetchLatestDiscountInfo();

      if (discountInfo.isNotEmpty) {
        final discount = discountInfo['discount'] as int;
        final event = discountInfo['event'] as String;

        final grandTotal = cart.finalAmount * (1 - discount / 100);

        // ignore: use_build_context_synchronously
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Early Bird Discount'),
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Event: $event'),
                  Text('Discount: $discount%'),
                  SizedBox(height: 10),
                  Text(
                      'Your grand total after discount: Rs.${grandTotal.toStringAsFixed(2)}'),
                ],
              ),
              actions: [
                ElevatedButton(
                  onPressed: () {
                    final ap =
                        Provider.of<AuthProvider>(context, listen: false);
                    List<String> tests = cart.getTestNames();

                    OrdersModel ordersModel = OrdersModel(
                      name: ap.userModel.name,
                      age: "20",
                      phone: ap.userModel.phoneNumber,
                      testNames: tests,
                      location: ap.userModel.address,
                      totalAmount: grandTotal > 1000
                          ? grandTotal.toString()
                          : (grandTotal + 100).toString(),
                      status: 1,
                      isAmountPaid: false,
                      orderDateTime: DateTime.now(),
                    );
                    navigate(context, CheckoutOrderScreen(order: ordersModel));
                  },
                  child: Text('Proceed'),
                ),
              ],
            );
          },
        );
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      print('Error showing discount dialog: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    // _fetchAndShowDiscountDialog();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartModel>(context, listen: false);
    final ap = Provider.of<AuthProvider>(context, listen: false);

    // cart.calculatePrices();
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
        title: const Text(
          'My Cart',
          style: TextStyle(
            // fontWeight: FontWeight.bold,
            color: AppColors.textColorDark,
          ),
        ),
      ),
      body: Stack(
        alignment:
            cart.cartItems.length == 0 ? Alignment.center : Alignment.topCenter,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(20)),
            child: cart.cartItems.length == 0
                ? Container(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image(image: AssetImage("assets/images/emptycart.png")),
                        Text(
                          "Nothing to see here🙁",
                          style: TextStyle(fontSize: 20),
                        )
                      ],
                    ),
                  )
                : SizedBox(
                    height: ScreenUtil().screenHeight * 0.5,
                    child: ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        shrinkWrap: false,
                        itemCount: cart.cartItems.length,
                        itemBuilder: (context, index) {
                          final test = cart.cartItems[index];
                          return Column(
                            children: [
                              LabTestTile(
                                isCartTile: true,
                                title: test.name,
                                specType: test.specType,
                                reportTime: test.reportTime,
                                mrp: (test.price + 500).toString(),
                                sp: (test.price).toString(),
                                onRemoveItem: () {
                                  cart.removeFromCart(test);
                                  setState(() {});
                                },
                              ),
                              heightBox(context, 20),
                            ],
                          );
                        }),
                  ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Visibility(
              visible: !(cart.cartItems.length == 0),
              child: Container(
                // height: ScreenUtil().screenHeight * 0.45,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 25,
                        offset: const Offset(0, -5))
                  ],
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30.0),
                    topRight: Radius.circular(30.0),
                  ),
                  color: AppColors
                      .boxBackgroundColor, // Change the background color as needed
                ),
                child: isLoading
                    ? SizedBox(
                        height: ScreenUtil().screenHeight * 0.4,
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Tests',
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.white),
                                ),
                                Text(
                                  '${cart.cartItems.length}', // Replace with the actual total
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                          Divider(
                            color: Colors.white,
                            height: 2,
                            thickness: 2,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Sub Total',
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.white),
                                ),
                                Text(
                                  'Rs.${cart.subTotal}', // Replace with the actual total
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                          Divider(
                            color: Colors.white,
                            height: 2,
                            thickness: 2,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Discount',
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.white),
                                ),
                                Text(
                                  'Rs.${cart.discount}', // Replace with the actual discount
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                          Divider(
                            color: Colors.white,
                            height: 2,
                            thickness: 2,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Amount',
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.white),
                                ),
                                Text(
                                  'Rs.${cart.finalAmount}', // Replace with the actual amount
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                          Divider(
                            color: Colors.white,
                            height: 2,
                            thickness: 2,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Grand Total',
                                  style: TextStyle(
                                      fontSize: 24, color: Colors.white),
                                ),
                                Text(
                                  'Rs.${cart.finalAmount}', // Replace with the actual grand total
                                  style: TextStyle(
                                      fontSize: 24, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                          heightBox(context, 20),
                          Container(
                            height: ScreenUtil().setHeight(50),
                            width: ScreenUtil().setWidth(
                                200), // Replace with your desired height
                            child: ElevatedButton(
                              onPressed: () async {
                                setState(() {
                                  isLoading = true;
                                });
                                Map<String, dynamic> discountInfo =
                                    await FirebaseDiscountService
                                        .fetchLatestDiscountInfo();
                                if (discountInfo.isEmpty) {
                                  List<String> tests = cart.getTestNames();

                                  OrdersModel ordersModel = OrdersModel(
                                    name: ap.userModel.name,
                                    age: "20",
                                    phone: ap.userModel.phoneNumber,
                                    testNames: tests,
                                    location: ap.userModel.address,
                                    totalAmount: cart.finalAmount > 1000
                                        ? cart.finalAmount.toString()
                                        : (cart.finalAmount + 100).toString(),
                                    status: 1,
                                    isAmountPaid: false,
                                    orderDateTime: DateTime.now(),
                                  );
                                  setState(() {
                                    isLoading = false;
                                  });
                                  navigate(context,
                                      CheckoutOrderScreen(order: ordersModel));
                                } else if (discountInfo.isNotEmpty) {
                                  _fetchAndShowDiscountDialog();
                                  setState(() {
                                    isLoading = false;
                                  });
                                }
                              },
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all<Color>(
                                    AppColors
                                        .primaryDark), // Replace with your desired color
                              ),
                              child: Text('Continue to Checkout',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: ScreenUtil().setSp(15))),
                            ),
                          ),
                          heightBox(context, 40)
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
