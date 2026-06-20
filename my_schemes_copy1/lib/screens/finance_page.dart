import 'package:flutter/material.dart';

class FinancePage extends StatelessWidget {
  final List<Map<String, String>> schemes = [
    {
      'title': 'Jan Dhan Yojana',
      'description': 'Ensures financial inclusion by providing bank accounts to every household.'
    },
    {
      'title': 'Atal Pension Yojana',
      'description': 'Provides pension benefits to workers in the unorganized sector.'
    },
    {
      'title': 'PM Vaya Vandana Yojana',
      'description': 'Pension scheme for senior citizens with assured returns.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Banking & Financial Services')),
      body: ListView.builder(
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return Card(
            margin: const EdgeInsets.all(10),
            color: Colors.indigo.shade50,
            child: ListTile(
              leading: const Icon(Icons.account_balance_wallet, color: Colors.indigo),
              title: Text(scheme['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(scheme['description']!),
            ),
          );
        },
      ),
    );
  }
}
