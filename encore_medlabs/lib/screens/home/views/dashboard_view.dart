import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/constants/profiles_list.dart';
import 'package:encore_medlabs/screens/categorical_tests/category_screen.dart';
import 'package:encore_medlabs/screens/contact_doctors/contact_doctors_screen.dart';
import 'package:encore_medlabs/screens/home/widgets/long_container.dart';
import 'package:encore_medlabs/screens/home/widgets/rounded_square_box.dart';
import 'package:encore_medlabs/screens/home/widgets/short_container.dart';
import 'package:encore_medlabs/screens/home/widgets/top_picks_container.dart';
import 'package:encore_medlabs/screens/lab_tests/lab_test_screen.dart';
import 'package:encore_medlabs/screens/medicine/medicine_screen.dart';
import 'package:encore_medlabs/screens/organ_categorical_tests.dart/organ_tests_screen.dart';
import 'package:encore_medlabs/screens/test_profiles/test_profile.dart';
import 'package:encore_medlabs/utils/navigation.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:encore_medlabs/utils/utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:vs_scrollbar/vs_scrollbar.dart';
import 'package:whatsapp_unilink/whatsapp_unilink.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  final CarouselSliderController _carouselController = CarouselSliderController();
  late Future<List<String>> _bannerImages;

  final _scrollController = ScrollController();
  Future<List<String>> getBannerImages() async {
    try {
      final QuerySnapshot<Map<String, dynamic>> snapshot =
          await FirebaseFirestore.instance.collection('banners').get();

      return snapshot.docs.map((DocumentSnapshot<Map<String, dynamic>> doc) {
        return doc['image'] as String;
      }).toList();
    } catch (e) {
      print('Error fetching banner images: $e');
      return [];
    }
  }

  final wspLink = const WhatsAppUnilink(
    phoneNumber: '+91 9234535355',
    text: "Hey! I want to know more about Encore Medlabs",
  );
  @override
  void initState() {
    _bannerImages = getBannerImages();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print(FirebaseAuth.instance.currentUser);
    return Container(
      decoration: const BoxDecoration(
        // gradient: AppColors.homeGradient,
        color: AppColors.homeBgColor,
      ),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.primaryLighter,
          elevation: 5,
          centerTitle: false,
          leading: IconButton(
            onPressed: () {
              ZoomDrawer.of(context)!.toggle();
            },
            icon: Icon(
              Ionicons.ios_menu,
              size: ScreenUtil().setSp(24),
              color: Colors.black,
            ),
          ),
          title: Text(
            'Good ${Utils.greetingOfTheDay()}',
            style: const TextStyle(
              // fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          // actions: [],
        ),
        backgroundColor: Colors.transparent,
        body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                heightBox(context, 20),
                FutureBuilder<List<String>>(
                    future: _bannerImages,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}');
                      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return const Text('No banner images available.');
                      } else {
                        return CarouselSlider.builder(
                          carouselController: _carouselController,
                          itemCount: snapshot.data!.length,
                          itemBuilder: (context, index, realIndex) {
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Container(
                                height: ScreenUtil().setHeight(120),
                                width: ScreenUtil().setWidth(350),
                                color: const Color(0xffF5DDB2),
                                child: CachedNetworkImage(
                                  imageUrl: snapshot.data![index],
                                  fit: BoxFit.cover,
                                  placeholder: (_, __) =>
                                      const _BannerFallback(),
                                  errorWidget: (_, __, ___) =>
                                      const _BannerFallback(),
                                ),
                              ),
                            );
                          },
                          options: CarouselOptions(
                            height: ScreenUtil().setHeight(120),
                            enlargeCenterPage: true,
                            autoPlay: true,
                            aspectRatio: 16 / 9,
                            autoPlayCurve: Curves.fastOutSlowIn,
                            enableInfiniteScroll: true,
                            autoPlayAnimationDuration:
                                const Duration(milliseconds: 800),
                            viewportFraction: 0.8,
                          ),
                        );
                      }
                    }),
                heightBox(context, 25),
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: ScreenUtil().setSp(10)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      "Services:".text.xl.color(AppColors.black).bold.make(),
                      heightBox(context, 15),
                      InkWell(
                        onTap: () => navigate(context, const LabTestScreen()),
                        child: LongContainer(
                            title: "Lab Tests",
                            subtitle:
                                "Convenient Sample Collection, Book Tests.",
                            width: ScreenUtil().screenWidth,
                            height: ScreenUtil().setHeight(90),
                            asset: 'microscope'),
                      ),
                      InkWell(
                        onTap: () =>
                            navigate(context, const MedicineShopScreen()),
                        child: LongContainer(
                            title: "Medicines",
                            subtitle: "Order medicines and essentials",
                            width: ScreenUtil().screenWidth,
                            height: ScreenUtil().setHeight(90),
                            asset: 'medicine'),
                      ),
                      Row(
                        children: [
                          InkWell(
                            onTap: () =>
                                navigate(context, const ContaactDoctorScreen()),
                            child: ShortContainer(
                              width: ScreenUtil().screenWidth * 0.42,
                              height: ScreenUtil().setHeight(90),
                              asset: "px",
                              title: "Know our Doctors",
                            ),
                          ),
                          widthBox(context, 6),
                          GestureDetector(
                            onTap: () {
                              // ignore: deprecated_member_use
                              launch("$wspLink");
                            },
                            child: ShortContainer(
                              width: ScreenUtil().screenWidth * 0.42,
                              height: ScreenUtil().setHeight(90),
                              asset: "wsp",
                              title: "Whatsapp Us  ",
                            ),
                          ),
                        ],
                      ),
                      heightBox(context, 20),
                      "Top Picks:".text.xl.color(AppColors.black).bold.make(),
                      heightBox(context, 10),
                      Center(
                        child: SizedBox(
                          height: ScreenUtil().screenHeight * 0.16,
                          child: VsScrollbar(
                            controller: _scrollController,
                            child: ListView.builder(
                              controller: _scrollController,
                              // clipBehavior: Clip.none,
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemCount: profiles.length,
                              itemBuilder: (BuildContext context, int index) {
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ProfileTestsPage(
                                            profile: profiles[index]),
                                      ),
                                    );
                                  },
                                  child: TopPicksContainer(
                                      title: profiles[index]['profileName'],
                                      tests: profiles[index]['tests'].length,
                                      price: profiles[index]['Price']),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      heightBox(context, 20),
                      "Top Categories:"
                          .text
                          .xl
                          .color(AppColors.black)
                          .bold
                          .make(),
                      heightBox(context, 15),
                      SizedBox(
                          height: ScreenUtil().setHeight(110),
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              RoundedSquareBox(
                                  asset: "biochemistry",
                                  title: "Biochemistry",
                                  onPressed: () {
                                    navigate(
                                        context,
                                        const CategoricalTests(
                                            type: "biochemistry"));
                                  }),
                              RoundedSquareBox(
                                  asset: "thyroid",
                                  title: "Thyroid",
                                  onPressed: () {
                                    navigate(
                                        context,
                                        const CategoricalTests(
                                            type: "thyroid"));
                                  }),
                              RoundedSquareBox(
                                  asset: "microscope",
                                  title: "Clinical Path.",
                                  onPressed: () {
                                    navigate(
                                        context,
                                        const CategoricalTests(
                                            type: "clinical"));
                                  }),
                              RoundedSquareBox(
                                  asset: "hematology",
                                  title: "Hematology",
                                  onPressed: () {
                                    navigate(
                                        context,
                                        const CategoricalTests(
                                            type: "hematology"));
                                  }),
                              RoundedSquareBox(
                                  asset: "histopathology",
                                  title: "Histopathology",
                                  onPressed: () {
                                    navigate(
                                        context,
                                        const CategoricalTests(
                                            type: "histopathology"));
                                  }),
                              RoundedSquareBox(
                                  asset: "microbiology",
                                  title: "Microbiology",
                                  onPressed: () {
                                    navigate(
                                        context,
                                        const CategoricalTests(
                                            type: "microbiology"));
                                  }),
                              RoundedSquareBox(
                                  asset: "serology",
                                  title: "Serology",
                                  onPressed: () {
                                    navigate(
                                        context,
                                        const CategoricalTests(
                                            type: "serology"));
                                  }),
                              RoundedSquareBox(
                                  asset: "anaemia",
                                  title: "Anemia",
                                  onPressed: () {
                                    navigate(context,
                                        const OrganTests(type: "anemia"));
                                  }),
                              RoundedSquareBox(
                                  asset: "artheritis",
                                  title: "Arthritis",
                                  onPressed: () {
                                    navigate(context,
                                        const OrganTests(type: "arthritis"));
                                  }),
                              RoundedSquareBox(
                                  asset: "cancer",
                                  title: "Cancer",
                                  onPressed: () {
                                    navigate(context,
                                        const OrganTests(type: "cancer"));
                                  }),
                              RoundedSquareBox(
                                  asset: "heart",
                                  title: "Heart",
                                  onPressed: () {
                                    navigate(context,
                                        const OrganTests(type: "heart"));
                                  }),
                              RoundedSquareBox(
                                  asset: "hepatitis",
                                  title: "Hepatitis",
                                  onPressed: () {
                                    navigate(context,
                                        const OrganTests(type: "hepatitis"));
                                  }),
                            ],
                          )),
                      SizedBox(
                        height: ScreenUtil().screenHeight * 0.4,
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BannerFallback extends StatelessWidget {
  const _BannerFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xffDEC886),
            Color(0xffB07D3F),
          ],
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Encore Medlabs",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: ScreenUtil().setSp(15),
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
                ),
                SizedBox(height: ScreenUtil().setHeight(4)),
                Text(
                  "Lab tests, medicines & care\nat your doorstep",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: ScreenUtil().setSp(10),
                    fontWeight: FontWeight.w500,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: ScreenUtil().setWidth(60),
            height: ScreenUtil().setWidth(60),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.2),
              border: Border.all(
                color: Colors.white.withOpacity(0.4),
                width: 1,
              ),
            ),
            padding: const EdgeInsets.all(8),
            child: Image.asset(
              'assets/images/app_logo_only.png',
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
