import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Color(0xFF101010),
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: Color(0xFF101010),
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  runApp(const HlwApp());
}

class HlwApp extends StatelessWidget {
  const HlwApp({super.key});

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFD4AF37);
    return MaterialApp(
      title: 'HLW',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101010),
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          brightness: Brightness.dark,
          surface: const Color(0xFF101010),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF101010),
          foregroundColor: gold,
          centerTitle: true,
          elevation: 0,
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: gold,
        ),
      ),
      home: const HlwWebPage(),
    );
  }
}

class HlwWebPage extends StatefulWidget {
  const HlwWebPage({super.key});

  @override
  State<HlwWebPage> createState() => _HlwWebPageState();
}

class _HlwWebPageState extends State<HlwWebPage> {
  static const _gold = Color(0xFFD4AF37);
  static final Uri _homeUri = Uri.parse('https://www.hlwb06.com');

  late final WebViewController _controller;
  int _progress = 0;
  bool _hasError = false;
  bool _canGoBack = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF101010))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            if (mounted) setState(() => _progress = progress);
          },
          onPageStarted: (_) {
            if (mounted) setState(() {
              _hasError = false;
              _progress = 0;
            });
          },
          onPageFinished: (_) async {
            final canBack = await _controller.canGoBack();
            if (mounted) setState(() {
              _progress = 100;
              _canGoBack = canBack;
            });
          },
          onWebResourceError: (error) {
            if (error.isForMainFrame == true && mounted) {
              setState(() => _hasError = true);
            }
          },
          onNavigationRequest: (request) {
            final uri = Uri.tryParse(request.url);
            if (uri == null) return NavigationDecision.prevent;
            if (uri.scheme == 'https' || uri.scheme == 'http') {
              return NavigationDecision.navigate;
            }
            return NavigationDecision.prevent;
          },
        ),
      )
      ..loadRequest(_homeUri);
  }

  Future<void> _refresh() async {
    setState(() => _hasError = false);
    await _controller.reload();
  }

  Future<void> _goBack() async {
    if (await _controller.canGoBack()) {
      await _controller.goBack();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 58,
        leading: IconButton(
          tooltip: '返回',
          onPressed: _canGoBack ? _goBack : null,
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('HLW', style: TextStyle(
              color: _gold, fontSize: 21, fontWeight: FontWeight.w800,
              letterSpacing: 3,
            )),
            Text('MOBILE', style: TextStyle(
              color: Colors.white54, fontSize: 9, letterSpacing: 2,
            )),
          ],
        ),
        actions: [
          IconButton(
            tooltip: '刷新',
            onPressed: _refresh,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_progress < 100 && !_hasError)
            Align(
              alignment: Alignment.topCenter,
              child: LinearProgressIndicator(
                value: _progress == 0 ? null : _progress / 100,
                minHeight: 2,
                backgroundColor: Colors.transparent,
                color: _gold,
              ),
            ),
          if (_hasError)
            ColoredBox(
              color: const Color(0xFF101010),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.wifi_off_rounded,
                          color: _gold, size: 48),
                      const SizedBox(height: 18),
                      const Text('网页暂时无法加载',
                          style: TextStyle(fontSize: 18,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text('请检查网络连接后重试。',
                          style: TextStyle(color: Colors.white60)),
                      const SizedBox(height: 22),
                      FilledButton.icon(
                        onPressed: _refresh,
                        icon: const Icon(Icons.refresh),
                        label: const Text('重新加载'),
                        style: FilledButton.styleFrom(
                          backgroundColor: _gold,
                          foregroundColor: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
