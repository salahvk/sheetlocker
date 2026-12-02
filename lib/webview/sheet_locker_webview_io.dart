import 'dart:io' show Platform;

import 'package:flutter/material.dart';

import 'sheet_locker_webview_macos.dart' as macos;
import 'sheet_locker_webview_windows.dart' as windows;

class SheetLockerWebView extends StatelessWidget {
  const SheetLockerWebView({super.key});

  @override
  Widget build(BuildContext context) {
    if (Platform.isWindows) {
      return const windows.SheetLockerWebView();
    }
    return const macos.SheetLockerWebView();
  }
}