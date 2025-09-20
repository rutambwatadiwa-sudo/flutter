import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/policy_pdf_viwer_page.dart';
import '../../data/policies_data.dart';
import '../../models/policy.dart';


class PolicyListScreen extends StatelessWidget {
  const PolicyListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Environmental Policies'),
      automaticallyImplyLeading: false,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: kPolicies.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) {
          final Policy doc = kPolicies[i];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              title: Text(doc.title),
              subtitle: Text(doc.summary),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PolicyPdfViewer(doc: doc),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
