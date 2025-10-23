import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme {
  AppTheme._();

  // InputBorder
  static InputBorder inputFieldStyle(InputFieldStyle style,
      {Color borderColor = InputFields.inputFieldsDefaultOutline}) {
    if (style == InputFieldStyle.underline) {
      return UnderlineInputBorder(
        borderSide:
            BorderSide(width: 1.w, color: InputFields.inputFieldsFocusOutline),
      );
    } else {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(width: 0.5.w, color: borderColor),
        gapPadding: 0,
      );
    }
  }

  // Input decoration theme
  static final _inputDecorationTheme = InputDecorationTheme(
    contentPadding: EdgeInsets.symmetric(vertical: 11.h, horizontal: 16.w),
    filled: true,
    fillColor: InputFields.inputFieldsBgFill,
    hintStyle: _textStyle(
      fontSize: 17.sp,
      fontWeight: FontWeight.w400,
      letterSpacing: -.43.sp,
      height: 1.29,
      textColor: Texts.textsTertiary,
    ),
    labelStyle: const TextStyle(color: Texts.textsPrimary),
    border: inputFieldStyle(InputFieldStyle.outline),
    enabledBorder: inputFieldStyle(InputFieldStyle.outline),
    focusedBorder: inputFieldStyle(InputFieldStyle.outline,
        borderColor: InputFields.inputFieldsFocusOutline),
    errorBorder: inputFieldStyle(InputFieldStyle.outline,
        borderColor: InputFields.inputFieldsWrongOutline),
    focusedErrorBorder: inputFieldStyle(
      InputFieldStyle.outline,
      borderColor: InputFields.inputFieldsCorrectOutline,
    ),
    suffixIconColor: Texts.textsSecondary,
    disabledBorder: inputFieldStyle(InputFieldStyle.outline),
    errorStyle: _textStyle(
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.4.sp,
      textColor: Texts.textsBrand,
    ),
  );

  static TextStyle _textStyle({
    required double fontSize,
    Color? textColor = Texts.textsPrimary,
    FontWeight? fontWeight,
    double? height,
    double? letterSpacing,
  }) =>
      TextStyle(
        fontFamily: "Inter",
        color: textColor,
        fontSize: fontSize,
        fontWeight: fontWeight,
        height: height,
        letterSpacing: letterSpacing,
      );

  // Text theme
  static final TextTheme _textTheme = TextTheme(
    displayLarge: TextStyle(fontSize: 57.sp, fontWeight: FontWeight.w400),
    displayMedium: TextStyle(fontSize: 45.sp, fontWeight: FontWeight.w400),
    displaySmall: TextStyle(fontSize: 36.sp, fontWeight: FontWeight.w400),
    headlineLarge: TextStyle(
        fontSize: 34.sp,
        fontWeight: FontWeight.w400,
        letterSpacing: .4.sp,
        height: 1.21),
    headlineMedium: TextStyle(
        fontSize: 28.sp,
        fontWeight: FontWeight.w400,
        letterSpacing: .38.sp,
        height: 1.21),
    headlineSmall: TextStyle(
      fontSize: 22.sp,
      fontWeight: FontWeight.w400,
      letterSpacing: -.26.sp,
      height: 1.27,
    ),
    titleLarge: TextStyle(
      fontSize: 20.sp,
      fontWeight: FontWeight.w400,
      letterSpacing: -.45.sp,
      height: 1.25,
    ),
    titleMedium: TextStyle(
        fontSize: 17.sp,
        fontWeight: FontWeight.w400,
        letterSpacing: -.43.sp,
        height: 1.29),
    titleSmall: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w400),
    bodyLarge: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        letterSpacing: -.31.sp,
        height: 1.31),
    bodyMedium: TextStyle(
        fontSize: 15.sp,
        fontWeight: FontWeight.w400,
        letterSpacing: -.23.sp,
        height: 1.33),
    bodySmall: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w400),
    labelLarge: TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeight.w400,
        height: 1.38,
        letterSpacing: 0.08.sp),
    labelMedium:
        TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w400, height: 1.33),
    labelSmall: TextStyle(
        fontSize: 11.sp,
        fontWeight: FontWeight.w400,
        height: 1.18,
        letterSpacing: 0.06.sp),
  ).apply(bodyColor: Texts.textsPrimary, fontFamily: "Inter");

  // Date picker theme data
  static final DatePickerThemeData _datePickerThemeData = DatePickerThemeData(
    backgroundColor: AppColors.backgroundsPrimary,
    headerBackgroundColor: AppColors.brandsPrimaryCoralRed,
    headerForegroundColor: AppColors.textsWhite,
    // Day foreground
    dayForegroundColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColors.textsWhite;
      }
      return AppColors.textsPrimary;
    }),

    // Day background
    dayBackgroundColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColors.brandsPrimaryCoralRed;
      }
      return Colors.transparent;
    }),

    // Today background
    todayBackgroundColor: WidgetStatePropertyAll(
      AppColors.brandsPrimaryCoralRed.withValues(alpha: 0.5),
    ),

    // Today foreground
    todayForegroundColor:
        WidgetStatePropertyAll(AppColors.brandsPrimaryCoralRed),
    todayBorder: BorderSide.none,

    // Year foreground
    yearForegroundColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColors.textsWhite;
      }
      return AppColors.textsPrimary;
    }),

    // Year background
    yearBackgroundColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColors.brandsPrimaryCoralRed;
      }
      return Colors.transparent;
    }),

    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
    dayStyle: _textStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.5,
      textColor: AppColors.textsPrimary,
    ),
    cancelButtonStyle: TextButton.styleFrom(
      backgroundColor: Colors.transparent,
      foregroundColor: AppColors.stateColorsError,
    ),
    confirmButtonStyle: ElevatedButton.styleFrom(
      backgroundColor: AppColors.buttonsPrimaryFill,
      foregroundColor: AppColors.textsWhite,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.w)),
    ),
  );

  // Appbar icon theme
  static final IconThemeData _appbarIconTheme = IconThemeData(
    color: AppColors.miscellaneousNavBarsIconFill,
    applyTextScaling: false,
    size: 24.sp,
  );

  // Elevated button theme data
  static final ElevatedButtonThemeData _elevatedButtonThemeData =
      ElevatedButtonThemeData(
    style: ButtonStyle(
      shadowColor: WidgetStatePropertyAll(Colors.transparent),
      backgroundColor: WidgetStatePropertyAll(
        AppColors.buttonsPrimaryFill,
      ),
      foregroundColor: WidgetStatePropertyAll(AppColors.textsWhite),
      elevation: WidgetStatePropertyAll(0.0),
      padding: WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 20.w, vertical: 22.h),
      ),
      alignment: Alignment.center,
      visualDensity: VisualDensity.compact,
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      ),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    ),
  );

  // App bar theme
  static final AppBarTheme _appBarTheme = AppBarTheme(
    backgroundColor: Backgrounds.backgroundsPrimary,
    titleTextStyle: _textStyle(
      fontSize: 17.sp,
      fontWeight: FontWeight.w600,
      height: 1.29,
      letterSpacing: -0.43.sp,
      textColor: Texts.textsPrimary,
    ),
    centerTitle: true,
    iconTheme: _appbarIconTheme,
    foregroundColor: AppColors.miscellaneousNavBarsIconFill,
    actionsIconTheme: _appbarIconTheme,
    elevation: 0,
  );

  /*
    ==================== LIGHT THEME ====================
  */

  static final lightTheme = ThemeData(
    // Brightness
    brightness: Brightness.light,

    // Scaffold background
    scaffoldBackgroundColor: Backgrounds.backgroundsPrimary,

    // Primary and secondary color
    colorScheme: ColorScheme.light(primary: AppColors.brandsPrimaryCoralRed),

    // App theme
    appBarTheme: _appBarTheme,

    // Input decoration theme
    inputDecorationTheme: _inputDecorationTheme,

    // Font family
    fontFamily: 'Inter',

    // Selection text theme
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: Texts.textsTertiary,
      selectionColor: AppColors.brandsPrimaryCoralRed.withValues(alpha: 0.3),
      selectionHandleColor:
          AppColors.brandsPrimaryCoralRed.withValues(alpha: 0.3),
    ),

    // Text theme
    textTheme: _textTheme,

    // Date picker theme data
    datePickerTheme: _datePickerThemeData,

    // Elevated button theme
    elevatedButtonTheme: _elevatedButtonThemeData,

    // Divider
    dividerColor: Miscellaneous.miscellaneousGeneralsBorder,
  );
}
