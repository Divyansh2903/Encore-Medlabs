import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/constants/organ_categorical_tests.dart';
import 'package:encore_medlabs/screens/cart/add_to_cart_screen.dart';
import 'package:encore_medlabs/screens/cart/models/cart_model.dart';
import 'package:encore_medlabs/screens/cart/models/test_model.dart';
import 'package:encore_medlabs/screens/organ_categorical_tests.dart/widgets/organ_test_tile.dart';
import 'package:encore_medlabs/utils/navigation.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:encore_medlabs/widgets/back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:vs_scrollbar/vs_scrollbar.dart';

class OrganTests extends StatefulWidget {
  final String type;
  const OrganTests({super.key, required this.type});

  @override
  State<OrganTests> createState() => _OrganTestsState();
}

class _OrganTestsState extends State<OrganTests> {
  ScrollController _testController = ScrollController();
  ScrollController _profileController = ScrollController();
  List testsToShow = [];
  List profilesToShow = [];
  double profileHeightScale = 0.4;
  double testsHeightScale = 0.4;

  List<Map<String, String>> getProfilesForCategory(String selectedCategory) {
    return organCategoricalProfiles
        .where((test) => test["type"] == selectedCategory)
        .toList();
  }

  List<Map<String, String>> getTestsForCategory(String selectedCategory) {
    return organCategoricalTests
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
    profilesToShow = getProfilesForCategory(widget.type);
    if (profilesToShow.length == 1) {
      profileHeightScale = 0.2;
      testsHeightScale = 0.6;
    }
    if (profilesToShow.length == 2) {
      profileHeightScale = 0.3;
      testsHeightScale = 0.5;
    }
    if (profilesToShow.isEmpty) {
      profileHeightScale = 0.0;
      testsHeightScale = 0.8;
    }
    super.initState();
  }

  @override
  void dispose() {
    _testController.dispose();
    _profileController.dispose();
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
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(15)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              heightBox(context, 20),
              "Profiles:".text.xl.color(AppColors.black).bold.make(),
              Visibility(
                visible: profileHeightScale == 0.0,
                child: "*No profiles for ${widget.type}*"
                    .text
                    .medium
                    .color(const Color.fromARGB(255, 97, 97, 97))
                    .makeCentered(),
              ),
              heightBox(context, 10),
              SizedBox(
                  height: ScreenUtil().screenHeight * profileHeightScale,
                  child: VsScrollbar(
                    controller: _profileController,
                    child: ListView.builder(
                        controller: _profileController,
                        physics: const BouncingScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: profilesToShow.length,
                        itemBuilder: (BuildContext context, int index) {
                          final labTest = profilesToShow[index];
                          final cart =
                              Provider.of<CartModel>(context, listen: false);
                          return Column(
                            children: [
                              OrganTestTile(
                                title: labTest['testName'],
                                mrp: (int.parse(labTest['price']) + 500)
                                    .toString(),
                                sp: (labTest['price']).toString(),
                                about: labTest['about'],
                                onAddToCart: () {
                                  cart.addToCart(Test(
                                      name: labTest['testName'],
                                      specType: "NAN",
                                      reportTime: "NAN",
                                      price: int.parse(labTest['price'])));
                                  // print(cart.cartItems.length);
                                  // print(cart.cartItems
                                  // .any((test) => test.name == labTest.name));
                                },
                              ),
                              heightBox(context, 20),
                            ],
                          );
                        }),
                  )),
              heightBox(context, 20),
              "Tests:".text.xl.color(AppColors.black).bold.make(),
              heightBox(context, 10),
              SizedBox(
                  height: ScreenUtil().screenHeight * testsHeightScale,
                  child: VsScrollbar(
                    controller: _testController,
                    child: ListView.builder(
                        controller: _testController,
                        physics: const BouncingScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: testsToShow.length,
                        itemBuilder: (BuildContext context, int index) {
                          final labTest = testsToShow[index];
                          final cart =
                              Provider.of<CartModel>(context, listen: false);
                          return Column(
                            children: [
                              OrganTestTile(
                                title: labTest['testName'],
                                mrp: (int.parse(labTest['price']) + 500)
                                    .toString(),
                                sp: (labTest['price']).toString(),
                                about: labTest['about'],
                                onAddToCart: () {
                                  cart.addToCart(Test(
                                      name: labTest['testName'],
                                      specType: "NAN",
                                      reportTime: "NAN",
                                      price: int.parse(labTest['price'])));
                                  // print(cart.cartItems.length);
                                  // print(cart.cartItems
                                  // .any((test) => test.name == labTest.name));
                                },
                              ),
                              heightBox(context, 20),
                            ],
                          );
                        }),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
