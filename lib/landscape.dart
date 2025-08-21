import 'package:apod/toolbar_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LandscapeScreen extends StatefulWidget {
  final ToolbarWrapper toolbarWrapper;
  const LandscapeScreen({super.key, required this.toolbarWrapper});

  @override
  State<LandscapeScreen> createState() => _LandscapeScreenState();
}

class _LandscapeScreenState extends State<LandscapeScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeRight,
      DeviceOrientation.landscapeLeft,
    ]);
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.transparent,
        body: (widget.toolbarWrapper.isFetched)
            ? (widget.toolbarWrapper.imagePresent)
                ? LayoutBuilder(builder: (context, constraints) {
                    return InteractiveViewer(
                        panEnabled: true,
                        maxScale: 5.0,
                        minScale: 1.0,
                        child: widget.toolbarWrapper
                            .fetchImage(context, constraints: constraints));
                  })
                : const Text('No image is present')
            : const CircularProgressIndicator(color: Colors.red),
      ),
    );
  }
}
