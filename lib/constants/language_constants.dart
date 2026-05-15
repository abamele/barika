import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

const String LAGUAGE_CODE = 'languageCode';

//languages code
const String ENGLISH = 'en';
const String FRENCH = 'fr';
const String TURKISH = 'tr';
const String ARABIC = 'ar';


Future<Locale> setLocale(String languageCode) async {
  SharedPreferences _prefs = await SharedPreferences.getInstance();
  await _prefs.setString(LAGUAGE_CODE, languageCode);
  return _locale(languageCode);
}

Future<Locale> getLocale() async {
  SharedPreferences _prefs = await SharedPreferences.getInstance();
  String languageCode = _prefs.getString(LAGUAGE_CODE) ?? ENGLISH;
  return _locale(languageCode);
}

Locale _locale(String languageCode) {
  switch (languageCode) {
    case ENGLISH:
      return const Locale(ENGLISH, 'EN');
    case FRENCH:
      return const Locale(FRENCH, "FR");
    case ARABIC:
      return const Locale(ARABIC, "AR");
    case TURKISH:
      return const Locale(TURKISH, "Tr");
    default:
      return const Locale(ENGLISH, 'En');
  }
}

AppLocalizations translation(BuildContext context) {
  return AppLocalizations.of(context)!;
}