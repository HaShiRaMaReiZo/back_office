import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PreviewContractPdfScreen extends StatefulWidget {
  const PreviewContractPdfScreen({super.key, required this.url});
  final String url;

  @override
  State<PreviewContractPdfScreen> createState() =>
      _PreviewContractPdfScreenState();
}

class _PreviewContractPdfScreenState extends State<PreviewContractPdfScreen> {
  bool _isLoading = true;
  WebViewController controller = WebViewController();

  @override
  Widget build(BuildContext context) {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..loadRequest(Uri.parse(widget.url))
      ..setNavigationDelegate(NavigationDelegate(
        onProgress: (progress) {
          if (progress >= 100) {
            setState(() {
              _isLoading = false;
            });
          }
        },
      ));

    return Scaffold(
      appBar: simpleToolBar(title: 'Preview Contract'),
      body: Column(
        children: [
          Visibility(
            visible: _isLoading,
            child: const LinearProgressIndicator(),
          ),
          Expanded(
            child: WebViewWidget(controller: controller),
          ),
        ],
      ),
    );
  }
}
