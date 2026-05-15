import 'package:encore_medlabs/constants/colors.dart';
import 'package:flutter/material.dart';

import 'package:logger/logger.dart';

import '../widgets/custom_text.dart';

class Utils {
  static final Logger _logger = Logger();

  static void xlog(
    dynamic message,
  ) =>
      _logger.d(
        message ?? 'Null received as message',
      );

  static Future<void> showCustomDialog({
    required BuildContext context,
    required String title,
    required String bodyText,
    List<Widget>? actions,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          scrollable: true,
          contentPadding: const EdgeInsets.all(10),
          buttonPadding: const EdgeInsets.all(10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(title,
              style:
                  const TextStyle(fontSize: 20, color: AppColors.primaryDark)),
          content: SubtitleText(
            text: bodyText,
            size: 14,
          ),
          actions: actions,
        );
      },
    );
  }

  static Future<void> showLoading({
    required BuildContext context,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Center(
            child: Text(
              'Please wait..',
              style: TextStyle(fontSize: 20, color: AppColors.primaryDark),
            ),
          ),
          content: const CircularProgressIndicator.adaptive(),
        );
      },
    );
  }

  // static Future<void> hideLoading({
  //   required BuildContext context,
  // }) async {
  //   await context.router.pop();
  // }

  static void showSucess(
    BuildContext context, {
    required String message,
  }) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        content: Text(
          message,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  static void showError(
    BuildContext context, {
    required String message,
  }) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        content: Text(
          message,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.red,
      ),
    );
  }

  static String greetingOfTheDay() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Morning';
    }
    if (hour < 17) {
      return 'Afternoon';
    }
    return 'Evening';
  }

  // static Future<XFile?> pickImage(
  //   ImageSource source,
  // ) async {
  //   final picker = ImagePicker();
  //   final image = await picker.pickImage(source: source);
  //   return image;
  // }
}
