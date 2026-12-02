import 'package:flutter/material.dart';

import 'webview/sheet_locker_webview.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SheetLockerApp());
}

class SheetLockerApp extends StatelessWidget {
  const SheetLockerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'SheetLocker',
      debugShowCheckedModeBanner: false,
      home: SheetLockerWebView(),
    );
  }
}