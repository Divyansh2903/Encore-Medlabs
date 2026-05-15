import 'package:encore_medlabs/constants/colors.dart';
import 'package:encore_medlabs/screens/home/views/dashboard_view.dart';
import 'package:encore_medlabs/screens/home/views/menu_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late ZoomDrawerController _controller;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = ZoomDrawerController();
  }

  @override
  void dispose() {
    _controller;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ZoomDrawer(
        disableDragGesture: false,
        menuScreen: const MenuView(),
        mainScreen: const Scaffold(body: DashboardView()),

        angle: 0,
        controller: _controller,
        borderRadius: 24,

        androidCloseOnBackTap: true,
        slideWidth: MediaQuery.of(context).size.width * 0.69,
        showShadow: true,
        // menuBackgroundColor: AppColor.primaryDark,
        menuBackgroundColor: AppColors.menuBgColor,
        drawerShadowsBackgroundColor: AppColors.primaryLighter,
        mainScreenTapClose: true,
      ),
    );
  }
}
