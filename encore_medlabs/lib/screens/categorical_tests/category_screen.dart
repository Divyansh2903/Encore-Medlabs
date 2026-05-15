import 'package:encore_medlabs/constants/categorical_tests.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/screens/cart/add_to_cart_screen.dart';
import 'package:encore_medlabs/screens/cart/models/cart_model.dart';
import 'package:encore_medlabs/screens/cart/models/test_model.dart';
import 'package:encore_medlabs/screens/lab_tests/widgets/lab_test_tile.dart';
import 'package:encore_medlabs/utils/navigation.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:encore_medlabs/widgets/back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:vs_scrollbar/vs_scrollbar.dart';

class CategoricalTests extends StatefulWidget {
  final String type;
  const CategoricalTests({super.key, required this.type});

  @override
  State<CategoricalTests> createState() => _CategoricalTestsState();
}

class _CategoricalTestsState extends State<CategoricalTests> {
  ScrollController _testController = ScrollController();
  List testsToShow = [];

  List<Map<String, String>> getTestsForCategory(String selectedCategory) {
    return categoricalTests
        .where((test) => test["type"] == selectedCategory)
        .toList();
  }

  String capitalizeFirstLetter(String text) {
    // ignore: unnecessary_null_comparison
    if (text == null || text.isEmpty) {
      return text;
    }
    return text[0].toUpperCase() + text.substring(1);
  }

  @override
  void initState() {
    testsToShow = getTestsForCategory(widget.type);
    super.initState();
  }

  @override
  void dispose() {
    _testController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartModel>(context, listen: true);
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
          '${capitalizeFirstLetter(widget.type)} Tests',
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
      body: Column(
        children: [
          heightBox(context, 20),
          Expanded(
            child: VsScrollbar(
              controller: _testController,
              child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(15)),
                  child: ListView.builder(
                      controller: _testController,
                      physics: const BouncingScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: testsToShow.length,
                      itemBuilder: (context, index) {
                        final labTest = testsToShow[index];
                        final cart = context.read<CartModel>();

                        return Column(
                          children: [
                            LabTestTile(
                              title: labTest['testName'],
                              mrp: (int.parse(labTest['price']) + 500)
                                  .toString(),
                              sp: (labTest['price']).toString(),
                              specType: "Null",
                              reportTime: labTest['reportTime'],
                              onAddToCart: () {
                                cart.addToCart(Test(
                                    name: labTest['testName'],
                                    specType: "NAN",
                                    reportTime: labTest['reportTime'],
                                    price: int.parse(labTest['price'])));
                              },
                            ),
                            heightBox(context, 20),
                          ],
                        );
                      })),
            ),
          ),
        ],
      ),
    );
  }
}
