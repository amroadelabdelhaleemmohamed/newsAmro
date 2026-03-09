import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppLocalization {
  static void changeLanguage(BuildContext context) {
    if (context.locale.languageCode == "en") {
      EasyLocalization.of(context)!.setLocale(Locale("ar"));
    } else {
      EasyLocalization.of(context)!.setLocale(Locale("en"));
    }
  }
}
