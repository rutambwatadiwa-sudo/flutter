import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 's_en.dart';
import 's_sn.dart';

abstract class S {
  S(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static S? of(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  static const LocalizationsDelegate<S> delegate = _SDelegate();

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('sn'),
  ];

  // General keys
  String get appTitle;
  String get home;
  String get map;
  String get marketplace;
  String get weather;
  String get account;
  String get welcome;
  String get hello;
  String get intro;
  String get askAnything;
  String get topicSustainability;
  String get topicClimate;
  String get topicPollution;
  String get topicRecycling;
  String get topicCarbon;
  String get topicEcosystem;

  // HomePage keys
  String get sensorData;
  String get airQuality;
  String get carbonFootprint;
  String get lessThanYesterday;
  String get viewDetails;
  String get aiAssistant;
  String get ecoGames;
  String get newsUpdates;
  String get takeAction;
  String get community;

  // Policies keys
  String get policies;
  String get environmentalPoliciesTitle;
  String get loading;
}

class _SDelegate extends LocalizationsDelegate<S> {
  const _SDelegate();

  @override
  Future<S> load(Locale locale) {
    return SynchronousFuture<S>(lookupS(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'sn'].contains(locale.languageCode);

  @override
  bool shouldReload(_SDelegate old) => false;
}

S lookupS(Locale locale) {
  switch (locale.languageCode) {
    case 'en':
      return SEn();
    case 'sn':
      return SSn();
  }
  throw FlutterError('Unsupported locale "$locale"');
}
