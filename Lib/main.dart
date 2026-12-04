import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DinoDashApp());
}

class DinoDashApp extends StatelessWidget {
  const DinoDashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Dino Dash',
      debugShowCheckedModeBanner: false,
      home: DinoDashHome(),
    );
  }
}

class DinoDashHome extends StatefulWidget {
  const DinoDashHome({super.key});

  @override
  State<DinoDashHome> createState() => _DinoDashHomeState();
}

class _DinoDashHomeState extends State<DinoDashHome> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFFF7F7F7))
      ..enableZoom(false)
      ..loadFlutterAsset('assets/dino_dash.html');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SafeArea(
        top: false,
        bottom: false,
        child: WebViewWidget(controller: _controller),
      ),
    );
  }
}
