import 'package:flutter/material.dart';

class LawJusticePage extends StatelessWidget {
  final List<Map<String, String>> schemes = [
    {
      'title': 'eCourts Mission Mode Project',
      'description': 'Digitizes court records and improves access to justice.'
    },
    {
      'title': 'Nyaya Mitra Scheme',
      'description': 'Assists citizens in accessing legal aid and resolving pending cases.'
    },
    {
      'title': 'Tele-Law Programme',
      'description': 'Provides free legal advice through Common Service Centres (CSCs).'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Public Safety, Law & Justice')),
      body: ListView.builder(
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return Card(
            margin: const EdgeInsets.all(10),
            color: Colors.grey.shade100,
            child: ListTile(
              leading: const Icon(Icons.gavel, color: Colors.grey),
              title: Text(scheme['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(scheme['description']!),
            ),
          );
        },
      ),
    );
  }
}
