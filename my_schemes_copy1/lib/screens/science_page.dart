// import 'package:flutter/material.dart';

// class SciencePage extends StatelessWidget {
//   final List<Map<String, String>> schemes = [
//     {
//       'title': 'Digital India Programme',
//       'description': 'Transforms India into a digitally empowered society and knowledge economy.'
//     },
//     {
//       'title': 'National Mission on Quantum Technologies',
//       'description': 'Promotes quantum computing, communication, and sensing technologies.'
//     },
//     {
//       'title': 'Innovation in Science Pursuit for Inspired Research (INSPIRE)',
//       'description': 'Encourages students to pursue careers in science and research.'
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Science & Innovation')),
//       body: ListView.builder(
//         itemCount: schemes.length,
//         itemBuilder: (context, index) {
//           final scheme = schemes[index];
//           return Card(
//             margin: const EdgeInsets.all(10),
//             color: Colors.cyan.shade50,
//             child: ListTile(
//               leading: const Icon(Icons.science, color: Colors.cyan),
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

class SciencePage extends StatefulWidget {
  const SciencePage({super.key});

  @override
  State<SciencePage> createState() => _SciencePageState();
}

class _SciencePageState extends State<SciencePage> {
  final List<Map<String, String>> schemes = [
    {
      "name": "ISRO Space Research Grants",
      "details": "Supports research in space technology.",
      "benefits": "Funding, mentorship, lab access.",
      "eligibility": "Researchers and students.",
      "application": "Apply via ISRO portal.",
      "documents": "Research proposal, ID, project plan."
    },
    {
      "name": "Department of Science & Technology Projects",
      "details": "Funding for scientific research projects.",
      "benefits": "Grants, scholarships, research support.",
      "eligibility": "Researchers, institutions.",
      "application": "Apply online on DST portal.",
      "documents": "Research proposal, institutional endorsement."
    },
    // ... add 18 more schemes similarly
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Science & Innovation", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.amber,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return SchemeCard(scheme: scheme, color: Colors.amber);
        },
      ),
    );
  }
}
