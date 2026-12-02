import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter_windows/webview_flutter_windows.dart';

import '../constants.dart';

class SheetLockerWebView extends StatefulWidget {
  const SheetLockerWebView({super.key});

  @override
  State<SheetLockerWebView> createState() => _SheetLockerWebViewState();
}

class _SheetLockerWebViewState extends State<SheetLockerWebView> {
  final _controller = WebviewController();
  final List<StreamSubscription<Object>> _subscriptions = [];
  var _initialized = false;
  var _isLoading = true;
  String? _initError;

  @override
  void initState() {
    super.initState();
    unawaited(_initWebView());
  }

  Future<void> _initWebView() async {
    try {
      await _controller.initialize();
      _subscriptions.add(
        _controller.loadingState.listen((state) {
          if (!mounted) return;
          setState(() {
            _isLoading = state == LoadingState.loading;
          });
        }),
      );
      await _controller.loadUrl(sheetLockerUrl);
      if (!mounted) return;
      setState(() => _initialized = true);
    } on PlatformException catch (e) {
      if (!mounted) return;
      setState(() {
        _initError = '${e.code}: ${e.message}';
        _initialized = false;
      });
    }
  }

  @override
  void dispose() {
    for (final sub in _subscriptions) {
      unawaited(sub.cancel());
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_initError != null) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'WebView failed to start.\n\n$_initError\n\n'
              'Install Microsoft Edge WebView2 Runtime if it is missing.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    if (!_initialized || !_controller.value.isInitialized) {
      return const Scaffold(
        body: ColoredBox(
          color: Colors.white,
          child: Center(
            child: CircularProgressIndicator(color: Color(0xFF34A853)),
          ),
        ),
      );
    }

    return Scaffold(
      body: Stack(
        children: [
          Webview(_controller),
          if (_isLoading)
            const ColoredBox(
              color: Colors.white,
              child: Center(
                child: CircularProgressIndicator(color: Color(0xFF34A853)),
              ),
            ),
        ],
      ),
    );
  }
}