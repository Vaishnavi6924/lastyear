// import 'package:flutter/material.dart';

// class SportsPage extends StatelessWidget {
//   final List<Map<String, String>> schemes = [
//     {
//       'title': 'Khelo India Programme',
//       'description': 'Aims to revive the sports culture and identify young talent in India.'
//     },
//     {
//       'title': 'Fit India Movement',
//       'description': 'Encourages citizens to adopt a healthy and active lifestyle.'
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Sports & Youth Schemes')),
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
//           color: Colors.orange.shade50,
//           child: ListTile(
//             leading: const Icon(Icons.sports_soccer, color: Colors.orange),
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

class SportsPage extends StatefulWidget {
  const SportsPage({super.key});

  @override
  State<SportsPage> createState() => _SportsPageState();
}

class _SportsPageState extends State<SportsPage> {
  final List<Map<String, String>> schemes = [
    {
      "name": "Khelo India",
      "details": "National programme for talent identification.",
      "benefits": "Financial support, scholarships.",
      "eligibility": "Young athletes aged 10–18.",
      "application": "Apply via Khelo India portal.",
      "documents": "Birth certificate, sports records."
    },
    {
      "name": "Rajiv Gandhi Khel Abhiyan",
      "details": "Promotes sports in rural areas.",
      "benefits": "Training facilities, coaching.",
      "eligibility": "Rural students interested in sports.",
      "application": "Through local sports authorities.",
      "documents": "Aadhaar, school certificate."
    },
    {
      "name": "National Sports Talent Contest",
      "details": "Identifies sports talent at school level.",
      "benefits": "Scholarships and training.",
      "eligibility": "School children.",
      "application": "Apply via school authorities.",
      "documents": "School ID, Aadhaar."
    },
    // ... add 17 more schemes similarly
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sports & Culture", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.redAccent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return SchemeCard(scheme: scheme, color: Colors.redAccent);
        },
      ),
    );
  }
}
