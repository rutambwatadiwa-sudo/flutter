import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PolicyPdfViewerPage extends StatelessWidget {
  final String pdfAssetPath;
  final String title;

  const PolicyPdfViewerPage({
    super.key,
    required this.pdfAssetPath,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFF004d26),
      ),
      body: SfPdfViewer.asset(pdfAssetPath),
    );
  }
}
