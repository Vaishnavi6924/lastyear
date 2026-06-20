// import 'package:flutter/material.dart';

// class TravelPage extends StatelessWidget {
//   final List<Map<String, String>> schemes = [
//     {
//       'title': 'Incredible India 2.0',
//       'description': 'Promotes India as a holistic tourism destination through global campaigns.'
//     },
//     {
//       'title': 'Dekho Apna Desh',
//       'description': 'Encourages domestic tourism by showcasing India’s cultural heritage.'
//     },
//     {
//       'title': 'Swadesh Darshan Scheme',
//       'description': 'Develops theme-based tourist circuits in India.'
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Travel & Tourism Schemes')),
//       body: ListView.builder(
//         itemCount: schemes.length,
//         itemBuilder: (context, index) {
//           final scheme = schemes[index];
//           return Card(
//             margin: const EdgeInsets.all(10),
//             color: Colors.lightBlue.shade50,
//             child: ListTile(
//               leading: const Icon(Icons.flight_takeoff, color: Colors.lightBlue),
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

class TravelPage extends StatefulWidget {
  const TravelPage({super.key});

  @override
  State<TravelPage> createState() => _TravelPageState();
}

class _TravelPageState extends State<TravelPage> {
  final List<Map<String, String>> schemes = [
    {
      "name": "Incredible India Tourism Campaign",
      "details": "Promotes domestic and international tourism.",
      "benefits": "Marketing, tour support.",
      "eligibility": "Tourism operators and citizens.",
      "application": "Apply via Ministry of Tourism.",
      "documents": "Business registration, ID proof."
    },
    {
      "name": "Swadesh Darshan Scheme",
      "details": "Integrated development of theme-based tourist circuits.",
      "benefits": "Infrastructure and promotion.",
      "eligibility": "Tourist sites in India.",
      "application": "Through state tourism boards.",
      "documents": "Project proposal."
    },
    // ... add 18 more schemes similarly
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Travel & Tourism", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.purple,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return SchemeCard(scheme: scheme, color: Colors.purple);
        },
      ),
    );
  }
}
