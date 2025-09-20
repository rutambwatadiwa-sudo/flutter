import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../../models/policy.dart';

class PolicyPdfViewer extends StatelessWidget {
  final Policy doc;
  const PolicyPdfViewer({super.key, required this.doc});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(doc.title)),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: colors.surfaceContainerHighest,
            padding: const EdgeInsets.all(12),
            child: Text(
              doc.summary,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: SfPdfViewer.asset(
              doc.assetPath,
              canShowScrollHead: true,
              canShowScrollStatus: true,
              enableDoubleTapZooming: true,
            ),
          ),
        ],
      ),
    );
  }
}
