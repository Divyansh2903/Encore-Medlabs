import 'package:encore_medlabs/constants/colors.dart';
import 'package:flutter/material.dart';

import '../constants/constants.dart';

InputDecoration xInputDecoration({String? hintText}) => InputDecoration(
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.transparent),
        borderRadius: BorderRadius.circular(
          Dimention.borderRadius,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(
          Dimention.borderRadius,
        ),
        borderSide: const BorderSide(
          color: Colors.transparent,
        ),
      ),
      contentPadding: const EdgeInsets.all(14),
      hintText: hintText,
      hintStyle: const TextStyle(color: AppColors.primaryDark),
      fillColor: const Color.fromARGB(255, 255, 255, 255),
      filled: true,
    );
