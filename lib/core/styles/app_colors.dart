import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  /// Button
  static const Color buttonBackgroundPrimary = PrimaryColor.s700;
  static const Color buttonBackgroundSecondary = NeutralColor.s50;
  static const Color buttonBackgroundTertiary = PrimaryColor.s50;
  static const Color buttonBackgroundGhostWhite = BaseColor.white;

  static const Color buttonBackgroundDangerPrimary = RedColor.s700;
  static const Color buttonBackgroundDangerSecondary = NeutralColor.s50;
  static const Color buttonBackgroundDangerTertiary = RedColor.s50;
  static const Color buttonBackgroundDangerGhostWhite = BaseColor.white;

  /// Text
  static const Color textWhite = BaseColor.white;
  static const Color textPrimary = NeutralColor.s900;
  static const Color textSecondary = NeutralColor.s700;
  static const Color textTertiary = NeutralColor.s500;
  static const Color textQuaternary = NeutralColor.s300;
  static const Color textDisabled = NeutralColor.s200;
  static const Color textProcessingPrimary = BlueColor.s600;
  static const Color textProcessingWeak = BlueColor.s50;

  static const Color textActivePrimary = PrimaryColor.s700;
  static const Color textErrorPrimary = RedColor.s600;
  static const Color textWarningPrimary = OrangeColor.s600;
  static const Color textSuccessPrimary = GreenColor.s600;
  static const Color textSecondaryColor = NeutralColor.s600;

  /// Border
  static const Color borderPrimary = NeutralColor.s100;
  static const Color borderSecondary = NeutralColor.s50;
  static const Color borderActive = PrimaryColor.s500;
  static const Color borderError = RedColor.s600;

  /// Background
  static const Color bgBase = BaseColor.white;
  static const Color bgPrimary = NeutralColor.s100;
  static const Color bgSecondary = NeutralColor.s50;
  static const Color bgActive = PrimaryColor.s700;
  static const Color bgBadgeOpen = NeutralColor.s50;
  static const Color bgBadgeSuccess = GreenColor.s50;
  static const Color bgBadgeProcessing = BlueColor.s50;
  static const Color bgBadgeWarning = OrangeColor.s50;
  static const Color bgBadgeWarningStrong = OrangeColor.s600;
  static const Color bgBadgeError = RedColor.s50;
  static const Color bgNeutralLight = NeutralColor.s25;
  static const Color bgCloudGray = NeutralColor.s400;
  static const Color bgTransparent = Colors.transparent;

  ///  Foreground
  static const Color fgPrimary = NeutralColor.s950;
  static const Color fgSecondary = NeutralColor.s700;

  /// Loading
  static const Color loadingPrimary = NeutralColor.s700;
  static const Color loadingBase = NeutralColor.s200;
}

class BaseColor {
  const BaseColor._();

  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;
  static const Color background = Color(0xfff0f0f0);
}

class PrimaryColor {
  const PrimaryColor._();

  static const Color s50 = Color(0xffedf7ff);
  static const Color s100 = Color(0xffd6ebff);
  static const Color s200 = Color(0xffebf2ef);
  static const Color s300 = Color(0xff83cbff);
  static const Color s400 = Color(0xff48aeff);
  static const Color s500 = Color(0xff1e1e1e);
  static const Color s600 = Color(0xff0667ff);
  static const Color s700 = Color(0xff0052ff);
  static const Color s800 = Color(0xff083fc5);
  static const Color s900 = Color(0xff0d3a9b);
  static const Color s950 = Color(0xff0e255d);
  static const LinearGradient sG = LinearGradient(
    colors: [Color(0xff4355f5), Color(0xffda00ff)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

class NeutralColor {
  const NeutralColor._();

  static const Color s25 = Color(0xfff9fafb);
  static const Color s50 = Color(0xfff3f3f4);
  static const Color s100 = Color(0xffe8e8ea);
  static const Color s200 = Color(0xffcfd1d4);
  static const Color s300 = Color(0xffb8babf);
  static const Color s400 = Color(0xffa0a3a9);
  static const Color s500 = Color(0xff888c94);
  static const Color s600 = Color(0xff70757e);
  static const Color s700 = Color(0xff595e69);
  static const Color s800 = Color(0xff414753);
  static const Color s900 = Color(0xff273243);
  static const Color s950 = Color(0xff111928);
}

class GreenColor {
  const GreenColor._();

  static const Color s50 = Color(0xfff0fdf1);
  static const Color s100 = Color(0xffdcfce0);
  static const Color s200 = Color(0xffbaf8c3);
  static const Color s300 = Color(0xff85f095);
  static const Color s400 = Color(0xff48e05f);
  static const Color s500 = Color(0xff20c739);
  static const Color s600 = Color(0xff15aa2c);
  static const Color s700 = Color(0xff148126);
  static const Color s800 = Color(0xff156623);
  static const Color s900 = Color(0xff13541f);
  static const Color s950 = Color(0xff052e0d);
}

class RedColor {
  const RedColor._();

  static const Color s50 = Color(0xfffff0f0);
  static const Color s100 = Color(0xffffe3e4);
  static const Color s200 = Color(0xffffcace);
  static const Color s300 = Color(0xffff9fa7);
  static const Color s400 = Color(0xffff6a79);
  static const Color s500 = Color(0xfffd364e);
  static const Color s600 = Color(0xffed1f42);
  static const Color s700 = Color(0xffc7092e);
  static const Color s800 = Color(0xffa60b2e);
  static const Color s900 = Color(0xff8e0d2f);
  static const Color s950 = Color(0xff500113);
}

class BlueColor {
  const BlueColor._();

  static const Color s50 = Color(0xffeff3ff);
  static const Color s100 = Color(0xffdce5fd);
  static const Color s200 = Color(0xffc0d1fd);
  static const Color s300 = Color(0xff95b5fb);
  static const Color s400 = Color(0xff638df7);
  static const Color s500 = Color(0xff315bf1);
  static const Color s600 = Color(0xff2946e7);
  static const Color s700 = Color(0xff2133d4);
  static const Color s800 = Color(0xff212cac);
  static const Color s900 = Color(0xff202a88);
  static const Color s950 = Color(0xff181d53);
}

class OrangeColor {
  const OrangeColor._();

  static const Color s50 = Color(0xfffff8ec);
  static const Color s100 = Color(0xfffff0d3);
  static const Color s200 = Color(0xffffdea5);
  static const Color s300 = Color(0xffffc56d);
  static const Color s400 = Color(0xffffa132);
  static const Color s500 = Color(0xffff840a);
  static const Color s600 = Color(0xffff6b00);
  static const Color s700 = Color(0xffcc4d02);
  static const Color s800 = Color(0xffa13c0b);
  static const Color s900 = Color(0xff82330c);
  static const Color s950 = Color(0xff461704);
}

class PurpleColor {
  const PurpleColor._();

  static const Color s50 = Color(0xFFF8F0FE);
  static const Color s100 = Color(0xFFEEDDFD);
  static const Color s200 = Color(0xFFDCD5FF);
  static const Color s300 = Color(0xFFCB99FA);
  static const Color s400 = Color(0xFFBA77F9);
  static const Color s500 = Color(0xFFA855F7);
  static const Color s600 = Color(0xFF8815F4);
  static const Color s700 = Color(0xFF6609BE);
  static const Color s800 = Color(0xFF44067F);
  static const Color s900 = Color(0xFF22033F);
  static const Color s950 = Color(0xFF120222);
}

class GradientColor {
  const GradientColor._();
  static const Color s50 = Color(0xff488EFF);
  static const Color s100 = Color(0xff0F50F9);
}

class GrayColor {
  const GrayColor._();

  static const Color s50 = Color(0xfff9f9f9);
  static const Color s100 = Color(0xffdce5fd);
  static const Color s200 = Color(0xffe8e8e8);
  static const Color s300 = Color(0xff95b5fb);
  static const Color s400 = Color(0xffB7B7B7);
  static const Color s500 = Color(0xffa6a6a6);
  static const Color s600 = Color(0xff2946e7);
  static const Color s700 = Color(0xff2133d4);
  static const Color s800 = Color(0xff212cac);
  static const Color s900 = Color(0xff121212);
  static const Color s950 = Color(0xff181d53);
}
