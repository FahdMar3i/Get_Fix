import 'package:get_fix/core/di/dependancy_injection.dart';
import 'package:flutter/material.dart';
import 'package:get_fix/firebase_options.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:async';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:device_preview/device_preview.dart';
import 'package:get_fix/app/my_app.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get_fix/core/notifications/fcm_notification.dart';

Future<void> clearOldCacheIfNeeded() async {
  final prefs = await SharedPreferences.getInstance();
  final packageInfo = await PackageInfo.fromPlatform();
  final currentVersion = packageInfo.buildNumber;

  final savedVersion = prefs.getString('last_version');

  if (savedVersion != currentVersion) {
    await DefaultCacheManager().emptyCache();
    await prefs.setString('last_version', currentVersion);
    debugPrint("✅ Old cache cleared due to app update.");
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  await Supabase.initialize(
    url: "https://sxhqekukygpkghrtylih.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InN4aHFla3VreWdwa2docnR5bGloIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzM0MzExNjgsImV4cCI6MjA4OTAwNzE2OH0.O11LUKg6ktG40kSXSNN9b-JgJils2JF3YWkidTERrD4",
  );
  // Run DI and non-critical tasks in parallel where possible
  await setupDI();
  
  // These tasks can run in background after UI setup or in parallel
  unawaited(clearOldCacheIfNeeded());
  
  final notificationsHelper = NotificationsHelper();
  unawaited(notificationsHelper.initNotifications().then((_) {
    notificationsHelper.setupFirebaseMessaging();
  }));

  runApp(DevicePreview(enabled: false, builder: (context) => MyApp()));
  CustomQuickAlert.initialize(navigatorKey);
}
