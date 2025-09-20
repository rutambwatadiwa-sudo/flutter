import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Global provider for app locale
final localeProvider = StateProvider<Locale>((ref) => const Locale('en'));
