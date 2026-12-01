import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

const _sheetLockerUrl = 'https://sheetlocker-website.netlify.app/';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  if (WebViewPlatform.instance is! WebKitWebViewPlatform) {
    WebViewPlatform.instance = WebKitWebViewPlatform();
  }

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

class SheetLockerWebView extends StatefulWidget {
  const SheetLockerWebView({super.key});

  @override
  State<SheetLockerWebView> createState() => _SheetLockerWebViewState();
}

class _SheetLockerWebViewState extends State<SheetLockerWebView> {
  late final WebViewController _controller;
  var _isLoading = true;

  @override
  void initState() {
    super.initState();

    late final PlatformWebViewControllerCreationParams params;
    if (WebViewPlatform.instance is WebKitWebViewPlatform) {
      params = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }

    _controller = WebViewController.fromPlatformCreationParams(params)
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) => setState(() => _isLoading = false),
        ),
      )
      ..loadRequest(Uri.parse(_sheetLockerUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            const ColoredBox(
              color: Colors.white,
              child: Center(
                child: CircularProgressIndicator(
                  color: Color(0xFF34A853),
                ),
              ),
            ),
        ],
      ),
    );
  }
}