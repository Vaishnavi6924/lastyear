// import 'package:flutter/material.dart';

// class WomenChildPage extends StatelessWidget {
//   final List<Map<String, String>> schemes = [
//     {
//       'title': 'Beti Bachao Beti Padhao',
//       'description': 'Promotes education and welfare of girl children in India.'
//     },
//     {
//       'title': 'Pradhan Mantri Matru Vandana Yojana',
//       'description': 'Provides maternity benefits to pregnant and lactating women.'
//     },
//     {
//       'title': 'Sukanya Samriddhi Yojana',
//       'description': 'Savings scheme for the girl child’s future education and marriage.'
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Women & Child Welfare')),
//       body: _buildSchemeList(),
//     );
//   }

//   Widget _buildSchemeList() {
//     return ListView.builder(
//       itemCount: schemes.length,
//       itemBuilder: (context, index) {
//         final scheme = schemes[index];
//         return Card(
//           margin: const EdgeInsets.all(10),
//           color: Colors.pink.shade50,
//           child: ListTile(
//             leading: const Icon(Icons.family_restroom, color: Colors.pink),
//             title: Text(scheme['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
//             subtitle: Text(scheme['description']!),
//           ),
//         );
//       },
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'scheme_card.dart';

class WomenChildPage extends StatefulWidget {
  const WomenChildPage({super.key});

  @override
  State<WomenChildPage> createState() => _WomenChildPageState();
}

class _WomenChildPageState extends State<WomenChildPage> {
  final List<Map<String, String>> schemes = [
    {
      "name": "Beti Bachao Beti Padhao",
      "details": "Promotes girl child education and protection.",
      "benefits": "Awareness campaigns, incentives.",
      "eligibility": "Families with girl child.",
      "application": "Apply through local authorities.",
      "documents": "Birth certificate, Aadhaar."
    },
    {
      "name": "One Stop Centre Scheme",
      "details": "Support for women affected by violence.",
      "benefits": "Counselling, medical aid, legal assistance.",
      "eligibility": "Women victims of violence.",
      "application": "Apply via One Stop Centres.",
      "documents": "ID proof, FIR or complaint."
    },
    // ... add 18 more schemes similarly
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Women & Child Welfare", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.pinkAccent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return SchemeCard(scheme: scheme, color: Colors.pinkAccent);
        },
      ),
    );
  }
}
