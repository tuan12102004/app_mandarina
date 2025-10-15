import 'package:flutter/material.dart';

class ColorRamp {
  static const Color coralRed50 = Color(0xFFFEF3F2);
  static const Color coralRed100 = Color(0xFFFEE4E2);
  static const Color coralRed200 = Color(0xFFFECDCA);
  static const Color coralRed300 = Color(0xFFFDA9A4);
  static const Color coralRed400 = Color(0xFFF97870);
  static const Color coralRed500 = Color(0xFFF0493E);
  static const Color coralRed600 = Color(0xFFDD3025);
  static const Color coralRed700 = Color(0xFFBA251B);
  static const Color coralRed800 = Color(0xFF9A221A);
  static const Color coralRed900 = Color(0xFF80221C);
  static const Color coralRed950 = Color(0xFF450E0A);
}

class Brands {
  static const Color brandsPrimaryCoralRed = ColorRamp.coralRed500;
}

class StateColors {
  static const Color stateColorsInfo = Color(0xFF007AFF);
  static const Color stateColorsSuccess = Color(0xFF34C759);
  static const Color stateColorsError = Color(0xFFFF3B30);
  static const Color stateColorsWarning = Color(0xFFFFCC00);
}

class Backgrounds {
  // Default
  static const Color backgroundsPrimary = Color(0xFFFFFFFF);
  static const Color backgroundsSecondary = Color(0xFFFAF9F9);
  static const Color backgroundsTertiary = Color(0xFFF4F3F3);

  // Brand
  static const Color backgroundsBrand = ColorRamp.coralRed100;
}

class Grayscale {
  static const Color grayscaleBlack = Color(0xFF000000);
  static const Color grayscaleWhite = Color(0xFFFFFFFF);
  static const Color grayscaleGray = Color(0xFF9E9797);
  static const Color grayscaleGray2 = Color(0xFFBCB6B6);
  static const Color grayscaleGray3 = Color(0xFFD5D2D2);
  static const Color grayscaleGray4 = Color(0xFFE8E6E6);
  static const Color grayscaleGray5 = Color(0xFFF4F3F3);
  static const Color grayscaleGray6 = Color(0xFFFAF9F9);
}

class ElementFills {
  static const Color elementFillsPrimary = Color(0x33807878);
  static const Color elementFillsSecondary = Color(0x29807878);
  static const Color elementFillsTertiary = Color(0x1F807878);
  static const Color elementFillsQuaternary = Color(0x14807878);
}

class Texts {
  static const Color textsPrimary = Color(0xFF000000);
  static const Color textsSecondary = Color(0x99000000);
  static const Color textsTertiary = Color(0x4D000000);
  static const Color textsQuaternary = Color(0x2E000000);
  static const Color textsBrand = ColorRamp.coralRed500;
  static const Color textsWhite = Color(0xFFFFFFFF);
}

class Buttons {
  static const Color buttonsPrimaryFill = Brands.brandsPrimaryCoralRed;
  static const Color buttonsPrimaryLabel = Color(0xFFFFFFFF);
  static const Color buttonsSecondaryFill = Color(0x26F0493E);
  static const Color buttonsSecondaryLabel = Brands.brandsPrimaryCoralRed;
  static const Color buttonsTertiaryFill = ElementFills.elementFillsSecondary;
  static const Color buttonsTertiaryLabel = Brands.brandsPrimaryCoralRed;
  static const Color buttonsDisabledFill = Color(0x1F807676);
  static const Color buttonsDisabledLabel = Texts.textsTertiary;
  static const Color buttonsPlainLabel = Brands.brandsPrimaryCoralRed;
}

class InputFields {
  static const Color inputFieldsBgFill = Color(0xFFFFFFFF);
  static const Color inputFieldsDisabledBgFill = Color(0xFFFAF9F9);
  static const Color inputFieldsFocusOutline = Brands.brandsPrimaryCoralRed;
  static const Color inputFieldsIconFill = Brands.brandsPrimaryCoralRed;
  static const Color inputFieldsCursorFill = Brands.brandsPrimaryCoralRed;
  static const Color inputFieldsDefaultOutline = Color(0x4D4A4545);
  static const Color inputFieldsCorrectOutline = StateColors.stateColorsSuccess;
  static const Color inputFieldsWrongOutline = StateColors.stateColorsError;
  static const Color inputFieldsWrongMessage = StateColors.stateColorsError;
  static const Color inputFieldsWeakPasswordOutline =
      StateColors.stateColorsWarning;
  static const Color inputFieldsWeakPasswordMessage =
      StateColors.stateColorsWarning;
}

class Separators {
  static const Color separatorsOpaque = Color(0xFFBCB6B6);
  static const Color separatorsNonOpaque = Color(0x57565454);
}

class Miscellaneous {
  static const Color miscellaneousBadgesFill = Brands.brandsPrimaryCoralRed;
  static const Color miscellaneousSegmentedSelectedFill =
      Brands.brandsPrimaryCoralRed;
  static const Color miscellaneousToggleFill = Brands.brandsPrimaryCoralRed;
  static const Color miscellaneousCheckBoxFill = Brands.brandsPrimaryCoralRed;
  static const Color miscellaneousCheckBoxStroke = Colors.black;
  static const Color miscellaneousRadioFill = Brands.brandsPrimaryCoralRed;
  static const Color miscellaneousGeneralsOverlay = Color(0x33000000);
  static const Color miscellaneousDialogsAlertsDialogBgFill = Color(0xFFFFFFFF);
  static const Color miscellaneousDialogsAlertsIconFill =
      Brands.brandsPrimaryCoralRed;
  static const Color miscellaneousNavBarsBgFill = Color(0xFFFFFFFF);
  static const Color miscellaneousNavBarsIconFill =
      Brands.brandsPrimaryCoralRed;
  static const Color miscellaneousGeneralsBorder = Color(0x4D000000);
  static const Color miscellaneousTabBarsBgFill = Color(0xFFFFFFFF);
  static const Color miscellaneousTabBarsTabSelected =
      Brands.brandsPrimaryCoralRed;
  static const Color miscellaneousTabBarsTabUnselected = Color(0xFF807878);
  static const Color miscellaneousComboBoxesMenuItemSelected =
      Brands.brandsPrimaryCoralRed;
  static const Color miscellaneousBottomSheetFill = Color(0xFFFFFFFF);
  static const Color miscellaneousSectionsFill = Color(0xFFF5F5F5);
  static const Color miscellaneousSectionsStroke = Color(0x33000000);
}

class AppColors {
  AppColors._();
// Brand
  static const Color brandsPrimaryCoralRed = Brands.brandsPrimaryCoralRed;

// State
  static const Color stateColorsInfo = StateColors.stateColorsInfo;
  static const Color stateColorsSuccess = StateColors.stateColorsSuccess;
  static const Color stateColorsError = StateColors.stateColorsError;
  static const Color stateColorsWarning = StateColors.stateColorsWarning;

// Backgrounds
  static const Color backgroundsPrimary = Backgrounds.backgroundsPrimary;
  static const Color backgroundsSecondary = Backgrounds.backgroundsSecondary;
  static const Color backgroundsTertiary = Backgrounds.backgroundsTertiary;

  static const Color backgroundsBrand = Backgrounds.backgroundsBrand;

// Grayscale
  static const Color grayscaleBlack = Grayscale.grayscaleBlack;
  static const Color grayscaleWhite = Grayscale.grayscaleWhite;
  static const Color grayscaleGray = Grayscale.grayscaleGray;
  static const Color grayscaleGray2 = Grayscale.grayscaleGray2;
  static const Color grayscaleGray3 = Grayscale.grayscaleGray3;
  static const Color grayscaleGray4 = Grayscale.grayscaleGray4;
  static const Color grayscaleGray5 = Grayscale.grayscaleGray5;

// ElementFills
  static const Color elementFillsPrimary = ElementFills.elementFillsPrimary;
  static const Color elementFillsSecondary = ElementFills.elementFillsSecondary;
  static const Color elementFillsTertiary = ElementFills.elementFillsTertiary;
  static const Color elementFillsQuaternary =
      ElementFills.elementFillsQuaternary;

// Texts
  static const Color textsPrimary = Texts.textsPrimary;
  static const Color textsSecondary = Texts.textsSecondary;
  static const Color textsTertiary = Texts.textsTertiary;
  static const Color textsQuaternary = Texts.textsQuaternary;

  static const Color textsBrand = Texts.textsBrand;
  static const Color textsWhite = Texts.textsWhite;

// Buttons
  static const Color buttonsPrimaryFill = Buttons.buttonsPrimaryFill;
  static const Color buttonsPrimaryLabel = Buttons.buttonsPrimaryLabel;
  static const Color buttonsSecondaryFill = Buttons.buttonsSecondaryFill;
  static const Color buttonsSecondaryLabel = Buttons.buttonsSecondaryLabel;
  static const Color buttonsTertiaryFill = Buttons.buttonsTertiaryFill;
  static const Color buttonsTertiaryLabel = Buttons.buttonsTertiaryLabel;
  static const Color buttonsDisabledFill = Buttons.buttonsDisabledFill;
  static const Color buttonsDisabledLabel = Buttons.buttonsDisabledLabel;
  static const Color buttonsPlainLabel = Buttons.buttonsPlainLabel;

// InputFields
  static const Color inputFieldsBgFill = InputFields.inputFieldsBgFill;
  static const Color inputFieldsDisabledBgFill =
      InputFields.inputFieldsDisabledBgFill;
  static const Color inputFieldsIconFill = InputFields.inputFieldsIconFill;
  static const Color inputFieldsCursorFill = InputFields.inputFieldsCursorFill;
  static const Color inputFieldsCorrectOutline =
      InputFields.inputFieldsCorrectOutline;
  static const Color inputFieldsFocusOutline =
      InputFields.inputFieldsFocusOutline;
  static const Color inputFieldsDefaultOutline =
      InputFields.inputFieldsDefaultOutline;
  static const Color inputFieldsWrongOutline =
      InputFields.inputFieldsWrongOutline;
  static const Color inputFieldsWrongMessage =
      InputFields.inputFieldsWrongMessage;
  static const Color inputFieldsWeakPasswordOutline =
      InputFields.inputFieldsWeakPasswordOutline;
  static const Color inputFieldsWeakPasswordMessage =
      InputFields.inputFieldsWeakPasswordMessage;

// Separators
  static const Color separatorsOpaque = Separators.separatorsOpaque;
  static const Color separatorsNonOpaque = Separators.separatorsNonOpaque;

// Miscellaneous
  static const Color miscellaneousBadgesFill =
      Miscellaneous.miscellaneousBadgesFill;
  static const Color miscellaneousSegmentedSelectedFill =
      Miscellaneous.miscellaneousSegmentedSelectedFill;
  static const Color miscellaneousToggleFill =
      Miscellaneous.miscellaneousToggleFill;
  static const Color miscellaneousCheckBoxFill =
      Miscellaneous.miscellaneousCheckBoxFill;
  static const Color miscellaneousCheckBoxStroke =
      Miscellaneous.miscellaneousCheckBoxStroke;
  static const Color miscellaneousRadioFill =
      Miscellaneous.miscellaneousRadioFill;
  static const Color miscellaneousGeneralsOverlay =
      Miscellaneous.miscellaneousGeneralsOverlay;
  static const Color miscellaneousDialogsAlertsDialogBgFill =
      Miscellaneous.miscellaneousDialogsAlertsDialogBgFill;
  static const Color miscellaneousDialogsAlertsIconFill =
      Miscellaneous.miscellaneousDialogsAlertsIconFill;
  static const Color miscellaneousNavBarsBgFill =
      Miscellaneous.miscellaneousNavBarsBgFill;
  static const Color miscellaneousNavBarsIconFill =
      Miscellaneous.miscellaneousNavBarsIconFill;
  static const Color miscellaneousGeneralsBorder =
      Miscellaneous.miscellaneousGeneralsBorder;
  static const Color miscellaneousTabBarsBgFill =
      Miscellaneous.miscellaneousTabBarsBgFill;
  static const Color miscellaneousTabBarsTabSelected =
      Miscellaneous.miscellaneousTabBarsTabSelected;
  static const Color miscellaneousTabBarsTabUnselected =
      Miscellaneous.miscellaneousTabBarsTabUnselected;
  static const Color miscellaneousComboBoxesMenuItemSelected =
      Miscellaneous.miscellaneousComboBoxesMenuItemSelected;
  static const Color miscellaneousBottomSheetFill =
      Miscellaneous.miscellaneousBottomSheetFill;
  static const Color miscellaneousSectionsFill =
      Miscellaneous.miscellaneousSectionsFill;
  static const Color miscellaneousSectionsStroke =
      Miscellaneous.miscellaneousSectionsStroke;

// Color
  static const Color transparent = Colors.transparent;
}
