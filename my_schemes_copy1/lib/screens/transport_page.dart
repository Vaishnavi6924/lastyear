// import 'package:flutter/material.dart';

// class TransportPage extends StatelessWidget {
//   final List<Map<String, String>> schemes = [
//     {
//       'title': 'Bharatmala Pariyojana',
//       'description': 'A road and highway development initiative connecting India’s economic corridors.'
//     },
//     {
//       'title': 'Sagarmala Project',
//       'description': 'Promotes port-led development through modernization and connectivity.'
//     },
//     {
//       'title': 'UDAN Scheme',
//       'description': 'Makes air travel affordable and boosts regional connectivity.'
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Transport & Infrastructure')),
//       body: ListView.builder(
//         itemCount: schemes.length,
//         itemBuilder: (context, index) {
//           final scheme = schemes[index];
//           return Card(
//             margin: const EdgeInsets.all(10),
//             color: Colors.teal.shade50,
//             child: ListTile(
//               leading: const Icon(Icons.directions_car, color: Colors.teal),
//               title: Text(scheme['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
//               subtitle: Text(scheme['description']!),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'scheme_card.dart';

class TransportPage extends StatefulWidget {
  const TransportPage({super.key});

  @override
  State<TransportPage> createState() => _TransportPageState();
}

class _TransportPageState extends State<TransportPage> {
  final List<Map<String, String>> schemes = [
    {
      "name": "National Electric Mobility Mission",
      "details": "Promotes electric vehicles adoption.",
      "benefits": "Subsidy on EV purchase.",
      "eligibility": "Individuals or companies buying EVs.",
      "application": "Apply via state EV policies.",
      "documents": "ID proof, vehicle details."
    },
    {
      "name": "Pradhan Mantri Gram Sadak Yojana",
      "details": "Rural road development program.",
      "benefits": "Infrastructure development in villages.",
      "eligibility": "Villages without road access.",
      "application": "Through local Panchayats.",
      "documents": "Village records."
    },
    // ... add 18 more schemes similarly
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Transport & Infrastructure", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return SchemeCard(scheme: scheme, color: Colors.indigo);
        },
      ),
    );
  }
}
