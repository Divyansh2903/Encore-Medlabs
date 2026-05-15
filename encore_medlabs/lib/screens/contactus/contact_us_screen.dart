// ignore_for_file: deprecated_member_use

import 'package:auto_size_text/auto_size_text.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/screens/contactus/widgets/contact_tile.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:encore_medlabs/widgets/back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:lottie/lottie.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:whatsapp_unilink/whatsapp_unilink.dart';

class ContactUsSreen extends StatefulWidget {
  const ContactUsSreen({super.key});

  @override
  State<ContactUsSreen> createState() => _ContactUsSreenState();
}

class _ContactUsSreenState extends State<ContactUsSreen> {
  double heightBox1 = 30;
  double heightBox2 = 10;
  double sidePadding = 30;

  //Contact links
  final encorePhone = "9234535355";
  final devPhone = "7970968771";
  String? encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((e) =>
            '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }

  final wspLink = const WhatsAppUnilink(
    phoneNumber: '+91 9234535355',
    text: "Hey! I want to know more about Encore Medlabs",
  );

  @override
  Widget build(BuildContext context) {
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
          'Contact Us',
          style: TextStyle(
            // fontWeight: FontWeight.bold,
            color: AppColors.textColorDark,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Lottie.asset(
              "assets/lottie/contactus.json",
              frameRate: FrameRate(60),
            ),
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(60.0),
                topRight: Radius.circular(60.0),
              ),
              child: GlassmorphicContainer(
                width: ScreenUtil().screenWidth,
                height: ScreenUtil().screenHeight,
                border: 0,
                blur: 2,
                borderRadius: 0,
                linearGradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.fromRGBO(255, 255, 255, 0.8),
                    Color.fromRGBO(255, 255, 255, 0.3)
                  ],
                  // stops: [
                  //   0.1,
                  //   1,
                  // ]
                ),
                borderGradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.fromRGBO(255, 255, 255, 1),
                    Color.fromRGBO(255, 242, 242, 1),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    heightBox(context, heightBox1),
                    "ENCORE MEDLABS PVT. LTD."
                        .text
                        .color(AppColors.primaryDark)
                        .xl2
                        .make()
                        .pSymmetric(h: sidePadding),
                    heightBox(context, heightBox1),
                    "Address: "
                        .text
                        .color(AppColors.primaryDark)
                        .xl2
                        .make()
                        .pSymmetric(h: sidePadding),
                    heightBox(context, heightBox2),
                    "Heritage health care & trauma center, near one india family mart, Jaganpura, Ramkrishan Nagar, Patna, Bihar, India"
                        .text
                        .color(AppColors.black)
                        .xl
                        .make()
                        .pSymmetric(h: sidePadding),
                    heightBox(context, heightBox1),
                    "Contact Information: "
                        .text
                        .color(AppColors.primaryDark)
                        .xl2
                        .make()
                        .pSymmetric(h: sidePadding),
                    heightBox(context, heightBox2),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: ScreenUtil().setSp(20)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ContactTile(
                              title: "Call",
                              asset: "call",
                              onTap: () => {
                                    launchUrl(Uri(
                                        scheme: 'tel',
                                        path: "+91 + $encorePhone"))
                                  }),
                          ContactTile(
                              title: "Whatsapp",
                              asset: "wsp",
                              onTap: () {
                                launch("$wspLink");
                              }),
                          ContactTile(
                              title: "Mail Us",
                              asset: "gmail",
                              onTap: () {
                                final Uri emailLaunchUri = Uri(
                                  scheme: 'mailto',
                                  path: 'encoremedlabspatna@gmail.com',
                                  query: encodeQueryParameters(<String, String>{
                                    'subject': 'Inquiry regarding Encore!!'
                                  }),
                                );
                                launchUrl(emailLaunchUri);
                              })
                        ],
                      ),
                    ),
                    heightBox(context, heightBox2 + 5),
                    Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: ScreenUtil().setSp(10)),
                        child: InkWell(
                          onTap: () {
                            const url = 'https://encoremedlabs.co.in/';
                            launch(url);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: ScreenUtil().setSp(10),
                                vertical: ScreenUtil().setSp(5)),
                            height: ScreenUtil().setHeight(55),
                            width: ScreenUtil().screenWidth * 0.76,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.08),
                                    spreadRadius: 1,
                                    blurRadius: 25,
                                    offset: const Offset(-6, 6))
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Image.asset(
                                  "assets/images/app_logo_only.png",
                                  height: ScreenUtil().setHeight(40),
                                  width: ScreenUtil().setWidth(40),
                                ),
                                const Spacer(),
                                AutoSizeText(
                                  "Visit our Website",
                                  maxLines: 1,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: AppColors.primaryDark,
                                      fontWeight: FontWeight.bold,
                                      fontSize: ScreenUtil().setSp(20)),
                                ),
                                const Spacer()
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    heightBox(context, heightBox1),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: ScreenUtil().setSp(40)),
                      child: Divider(
                        thickness: 1,
                        color: Vx.gray500,
                      ),
                    ),
                    heightBox(context, heightBox1),
                    // "Made by : "
                    //     .text
                    //     .color(Vx.gray500)
                    //     .bold
                    //     .xl
                    //     .makeCentered()
                    //     .pSymmetric(h: sidePadding),
                    // heightBox(context, heightBox2),
                    // "Divyansh Singh"
                    //     .text
                    //     .color(Vx.gray600)
                    //     .bold
                    //     .xl
                    //     .makeCentered()
                    //     .pSymmetric(h: sidePadding),
                    // heightBox(context, heightBox2 - 10),
                    // "(sdivyansh001@gmail.com)"
                    //     .text
                    //     .color(Vx.gray600)
                    //     .medium
                    //     .makeCentered()
                    //     .pSymmetric(h: sidePadding),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
