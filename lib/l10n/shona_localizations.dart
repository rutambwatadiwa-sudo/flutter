import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

/// ---------------------------
/// Material Localizations
/// ---------------------------
class ShonaMaterialLocalizations extends DefaultMaterialLocalizations {
  const ShonaMaterialLocalizations();

  @override
  String get okButtonLabel => 'Zvakanaka';       // OK
  @override
  String get cancelButtonLabel => 'Dzima';       // Cancel
  @override
  String get backButtonTooltip => 'Dzokera';     // Back
  @override
  String get closeButtonLabel => 'Vhara';        // Close
  @override
  String get continueButtonLabel => 'Enderera';  // Continue
  @override
  String get searchFieldLabel => 'Tsvaga';       // Search
  @override
  String get deleteButtonTooltip => 'Bvisa';     // Delete
  @override
  String get drawerLabel => 'Menyu';             // Drawer

  
}

class ShonaMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const ShonaMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'sn';

  @override
  Future<MaterialLocalizations> load(Locale locale) async {
    return const ShonaMaterialLocalizations();
  }

  @override
  bool shouldReload(ShonaMaterialLocalizationsDelegate old) => false;
}

/// ---------------------------
/// Cupertino Localizations
/// ---------------------------
class ShonaCupertinoLocalizations extends DefaultCupertinoLocalizations {
  const ShonaCupertinoLocalizations();

  @override
  String get todayLabel => 'Nhasi';                  // Today
  @override
  String get alertDialogLabel => 'Yambiro';          // Alert
  @override
  String get cutButtonLabel => 'Cheka';              // Cut
  @override
  String get copyButtonLabel => 'Kopa';              // Copy
  @override
  String get pasteButtonLabel => 'Namira';           // Paste
  @override
  String get selectAllButtonLabel => 'Sarudza zvese';// Select All
}

class ShonaCupertinoLocalizationsDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const ShonaCupertinoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'sn';

  @override
  Future<CupertinoLocalizations> load(Locale locale) async {
    return const ShonaCupertinoLocalizations();
  }

  @override
  bool shouldReload(ShonaCupertinoLocalizationsDelegate old) => false;
}
