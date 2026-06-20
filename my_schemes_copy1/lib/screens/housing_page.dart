// import 'package:flutter/material.dart';

// class HousingPage extends StatelessWidget {
//   final List<Map<String, String>> schemes = [
//     {
//       'title': 'Pradhan Mantri Awas Yojana (PMAY)',
//       'description': 'Provides affordable housing for all by 2024 through subsidies on home loans.'
//     },
//     {
//       'title': 'Rajiv Awas Yojana',
//       'description': 'Aims to make India slum-free by providing shelter to the urban poor.'
//     },
//     {
//       'title': 'Credit Linked Subsidy Scheme (CLSS)',
//       'description': 'Offers interest subsidy for home loans to EWS and LIG families.'
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Housing & Shelter')),
//       body: ListView.builder(
//         itemCount: schemes.length,
//         itemBuilder: (context, index) {
//           final scheme = schemes[index];
//           return Card(
//             margin: const EdgeInsets.all(10),
//             color: Colors.brown.shade50,
//             child: ListTile(
//               leading: const Icon(Icons.home, color: Colors.brown),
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

class HousingPage extends StatefulWidget {
  const HousingPage({super.key});

  @override
  State<HousingPage> createState() => _HousingPageState();
}

class _HousingPageState extends State<HousingPage> {
  final List<Map<String, String>> schemes = [
    {
      "name": "Pradhan Mantri Awas Yojana (Urban)",
      "details": "Affordable housing for urban poor.",
      "benefits": "Subsidized home loans.",
      "eligibility": "Urban poor without a pucca house.",
      "application": "Apply via PMAY portal.",
      "documents": "Aadhaar, income certificate, land details."
    },
    {
      "name": "Pradhan Mantri Awas Yojana (Rural)",
      "details": "Housing for rural poor.",
      "benefits": "Financial assistance for construction.",
      "eligibility": "Rural households without house.",
      "application": "Apply via Gram Panchayat office.",
      "documents": "Aadhaar, income certificate."
    },
    {
      "name": "Credit Linked Subsidy Scheme (CLSS)",
      "details": "Subsidy on home loans for EWS/LIG category.",
      "benefits": "Interest subsidy up to Rs. 2.67 lakh.",
      "eligibility": "EWS/LIG homebuyers.",
      "application": "Through banks and financial institutions.",
      "documents": "Income proof, Aadhaar, property documents."
    },
    {
      "name": "Affordable Housing in Partnership",
      "details": "Private sector collaboration for affordable houses.",
      "benefits": "Affordable homes with subsidies.",
      "eligibility": "Eligible urban poor families.",
      "application": "Apply via PMAY portal.",
      "documents": "Income proof, Aadhaar, property papers."
    },
    {
      "name": "Rajiv Awas Yojana",
      "details": "Slum-free India initiative.",
      "benefits": "Financial aid for housing slum dwellers.",
      "eligibility": "Families living in notified slums.",
      "application": "Through local authorities.",
      "documents": "Proof of residence, Aadhaar."
    },
    // ... add 15 more schemes similarly
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Housing & Shelter", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.brown,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return SchemeCard(scheme: scheme, color: Colors.brown);
        },
      ),
    );
  }
}
