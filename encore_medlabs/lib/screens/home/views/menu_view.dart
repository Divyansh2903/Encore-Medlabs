import 'package:auto_size_text/auto_size_text.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/screens/auth/landing_screen.dart';
import 'package:encore_medlabs/screens/contact_doctors/contact_doctors_screen.dart';
import 'package:encore_medlabs/screens/contactus/contact_us_screen.dart';
import 'package:encore_medlabs/screens/lab_tests/lab_test_screen.dart';
import 'package:encore_medlabs/screens/medicine/medicine_screen.dart';
import 'package:encore_medlabs/screens/orders/history_screen.dart';
import 'package:encore_medlabs/screens/profile/profile_screen.dart';
import 'package:encore_medlabs/screens/check_service/services_screen.dart';
import 'package:encore_medlabs/services/firebase_auth_services.dart';
import 'package:encore_medlabs/utils/navigation.dart';
import 'package:encore_medlabs/utils/sizedbox.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:provider/provider.dart';

import '../../../widgets/text_button.dart';

class MenuView extends StatelessWidget {
  const MenuView({super.key});

  @override
  Widget build(BuildContext context) {
    final ap = Provider.of<AuthProvider>(context, listen: false);
    List<String> nameParts = ap.userModel.name.split(" ");
    bool isDoubleInitial = nameParts.length > 1;
    return Container(
      padding: const EdgeInsets.only(left: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          heightBox(context, 40),
          IconButton(
            onPressed: () {
              ZoomDrawer.of(context)!.close();
            },
            icon: const Icon(
              AntDesign.close,
              size: 32,
              color: Colors.white,
            ),
          ),
          heightBox(context, 15),

          //Create avatar widget with border
          Container(
            width: ScreenUtil().setWidth(100),
            height: ScreenUtil().setHeight(100),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 10,
                    offset: const Offset(-6, 1))
              ],
              border: Border.all(
                color: Colors.white,
                width: 4,
              ),
              color: AppColors.primaryLighter,
              borderRadius: BorderRadius.circular(
                100,
              ),
            ),
            child: Center(
                child: Text(
              isDoubleInitial
                  ? nameParts[0][0] + nameParts[1][0]
                  : nameParts[0][0],
              style:
                  const TextStyle(color: AppColors.primaryDark, fontSize: 35),
            )),
          ),
          heightBox(context, 10),

          AutoSizeText(
            ap.userModel.name,
            minFontSize: 25,
            maxLines: 1,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          heightBox(context, 20),

          XTextButton(
            iconData: Ionicons.person_outline,
            text: 'Profile',
            onPressed: () => navigate(context, const ProfileScreen()),
          ),
          XTextButton(
            iconData: Icons.maps_home_work_outlined,
            text: 'Services',
            onPressed: () => navigate(context, const ServiceCheckScreen()),
          ),
          heightBox(context, 5),
          XTextButton(
            iconData: Icons.science_outlined,
            text: 'Lab Tests',
            onPressed: () => navigate(context, const LabTestScreen()),
          ),
          heightBox(context, 5),
          XTextButton(
            iconData: Icons.medical_services_outlined,
            text: 'Medicines',
            onPressed: () => navigate(context, const MedicineShopScreen()),
          ),
          heightBox(context, 5),
          XTextButton(
            iconData: AntDesign.contacts,
            text: 'Doctors',
            onPressed: () => navigate(context, const ContaactDoctorScreen()),
          ),
          XTextButton(
            iconData: Icons.history,
            text: 'Your Orders',
            onPressed: () => navigate(context, const HistoryPage()),
          ),
          XTextButton(
            iconData: AntDesign.customerservice,
            text: 'Contact Us',
            onPressed: () => navigate(context, const ContactUsSreen()),
          ),

          heightBox(context, 5),

          const Spacer(),
          Padding(
            padding: EdgeInsets.only(bottom: ScreenUtil().setSp(25)),
            child: XTextButton(
              iconData: AntDesign.logout,
              text: 'Logout',
              onPressed: () {
                ap.userSignOut().then((value) {
                  navigateRemove(context, const LandingScreen());
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
