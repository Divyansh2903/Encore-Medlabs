import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/constants/constants.dart';
import 'package:encore_medlabs/constants/lab_test.dart';
import 'package:encore_medlabs/screens/cart/add_to_cart_screen.dart';
import 'package:encore_medlabs/screens/cart/models/cart_model.dart';
import 'package:encore_medlabs/screens/cart/models/test_model.dart';
import 'package:encore_medlabs/screens/lab_tests/widgets/lab_test_tile.dart';
import 'package:encore_medlabs/services/firebase_auth_services.dart';
import 'package:encore_medlabs/utils/navigation.dart';
import 'package:encore_medlabs/utils/showSnackbar.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:encore_medlabs/widgets/back_button.dart';
import 'package:encore_medlabs/widgets/input_field_decoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:provider/provider.dart';
import 'package:vs_scrollbar/vs_scrollbar.dart';

class LabTest {
  final String name;
  final int price;
  final String specType;
  final String reportTime;

  LabTest(this.name, this.price, this.specType, this.reportTime);
}

class LabTestScreen extends StatefulWidget {
  final bool isLogin;
  const LabTestScreen({super.key, this.isLogin = true});

  @override
  State<LabTestScreen> createState() => _LabTestScreenState();
}

class _LabTestScreenState extends State<LabTestScreen> {
  List<LabTest> filteredLabTests = [];
  ScrollController _testController = ScrollController();

  final List<LabTest> labTests = List<LabTest>.generate(
    LabTests.labTestNames.length,
    (index) => LabTest(
        LabTests.labTestNames[index],
        LabTests.labTestPrices[index],
        LabTests.specType[index],
        LabTests.reportTime[index]),
  );
  void filterLabTests(String query) {
    print(query);
    if (query == "") {
      filteredLabTests = labTests;
    } else {
      setState(() {
        filteredLabTests = labTests.where((labTest) {
          return labTest.name.toLowerCase().contains(query.toLowerCase());
        }).toList();
      });
    }
  }

  @override
  void initState() {
    filterLabTests("");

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
        title: const Text(
          'Lab Tests',
          style: TextStyle(
            // fontWeight: FontWeight.bold,
            color: AppColors.textColorDark,
          ),
        ),
        actions: [
          Stack(
            children: [
              Visibility(
                visible: widget.isLogin,
                child: IconButton(
                  icon: Icon(
                    Icons.shopping_cart,
                    color: AppColors.textColorDark,
                  ), // Replace with your cart icon
                  onPressed: () {
                    navigate(context, AddToCartScreen());
                  },
                ),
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
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(30)),
            child: GlassmorphicContainer(
              width: ScreenUtil().screenWidth,
              height: ScreenUtil().setHeight(45),
              border: 1,
              blur: 2,
              borderRadius: Dimention.borderRadius * 2,
              linearGradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.9),
                  Colors.white.withOpacity(0.8),
                  Colors.white.withOpacity(0.7),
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
              child: TextField(
                onChanged: filterLabTests,
                decoration:
                    xInputDecoration(hintText: "Search among 1000+ tests")
                        .copyWith(
                            // fillColor: Colors.transparent,
                            filled: false,
                            prefixIcon: const Icon(
                              Ionicons.search,
                              color: AppColors.primaryDark,
                            ),
                            hintStyle: const TextStyle(
                                fontSize: 17, color: AppColors.primaryDark),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            )),
              ),
            ),
          ),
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
                      itemCount: filteredLabTests.length,
                      itemBuilder: (context, index) {
                        final labTest = filteredLabTests[index];
                        final cart = context.read<CartModel>();

                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (!widget.isLogin) {
                                  showSnackBar(
                                      context, "Please register to book tests");
                                }
                              },
                              child: LabTestTile(
                                  title: labTest.name,
                                  mrp: (labTest.price + 500).toString(),
                                  sp: (labTest.price).toString(),
                                  specType: labTest.specType,
                                  reportTime: labTest.reportTime,
                                  isLogin: widget.isLogin,
                                  onAddToCart: () {
                                    if (!context
                                        .read<AuthProvider>()
                                        .isSignedIn) {
                                      showSnackBar(context,
                                          "Please register to continue");
                                    } else {
                                      cart.addToCart(Test(
                                          name: labTest.name,
                                          specType: labTest.specType,
                                          reportTime: labTest.reportTime,
                                          price: labTest.price));
                                      // print(cart.cartItems.length);
                                      // print(cart.cartItems.any(
                                      //     (test) => test.name == labTest.name));
                                    }
                                  }),
                            ),
                            heightBox(context, 20),
                          ],
                        );
                      })),
            ),
          )
        ],
      ),
    );
  }
}
