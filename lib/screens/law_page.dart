// import 'package:flutter/material.dart';

// class LawJusticePage extends StatelessWidget {
//   final List<Map<String, String>> schemes = [
//     {
//       'title': 'eCourts Mission Mode Project',
//       'description': 'Digitizes court records and improves access to justice.'
//     },
//     {
//       'title': 'Nyaya Mitra Scheme',
//       'description': 'Assists citizens in accessing legal aid and resolving pending cases.'
//     },
//     {
//       'title': 'Tele-Law Programme',
//       'description': 'Provides free legal advice through Common Service Centres (CSCs).'
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Public Safety, Law & Justice')),
//       body: ListView.builder(
//         itemCount: schemes.length,
//         itemBuilder: (context, index) {
//           final scheme = schemes[index];
//           return Card(
//             margin: const EdgeInsets.all(10),
//             color: Colors.grey.shade100,
//             child: ListTile(
//               leading: const Icon(Icons.gavel, color: Colors.grey),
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
import 'package:url_launcher/url_launcher.dart';

class LawJusticePage extends StatelessWidget {
  const LawJusticePage({super.key});

  Future<void> _launchURL(BuildContext context, String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Could not open the website")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> schemes = [
      {
        'title': 'eCourts Mission Mode Project',
        'description':
            'Digitizes court records and enables online case tracking for citizens.',
        'url': 'https://ecourts.gov.in/',
      },
      {
        'title': 'Nyaya Mitra Scheme',
        'description':
            'Provides assistance to citizens for accessing legal aid and reducing case pendency.',
        'url': 'https://doj.gov.in/nyaya-mitra/',
      },
      {
        'title': 'Tele-Law Programme',
        'description':
            'Offers free legal advice via video conferencing through Common Service Centres (CSCs).',
        'url': 'https://tele-law.in/',
      },
      {
        'title': 'National Legal Services Authority (NALSA)',
        'description':
            'Provides free legal aid and ensures equal access to justice for all citizens.',
        'url': 'https://nalsa.gov.in/',
      },
      {
        'title': 'Pro Bono Legal Services Scheme',
        'description':
            'Encourages advocates to volunteer for providing free legal services to needy citizens.',
        'url': 'https://probono-doj.gov.in/',
      },
      {
        'title': 'eCommittee of Supreme Court',
        'description':
            'Promotes digital infrastructure and e-filing in Indian courts for faster justice delivery.',
        'url': 'https://ecommittee.gov.in/',
      },
      {
        'title': 'DISHA Scheme (Designated Information System for Holistic Access)',
        'description':
            'Aims at making court judgments and case information easily accessible to the public.',
        'url': 'https://doj.gov.in/',
      },
      {
        'title': 'Gram Nyayalayas Act',
        'description':
            'Provides for establishment of mobile village courts for speedy and inexpensive justice.',
        'url': 'https://doj.gov.in/gram-nyayalayas/',
      },
      {
        'title': 'Lok Adalat (People’s Court)',
        'description':
            'Alternative dispute resolution system for amicable settlement of cases.',
        'url': 'https://nalsa.gov.in/services/lok-adalats',
      },
      {
        'title': 'Fast Track Courts',
        'description':
            'Special courts set up to dispose of long-pending and sensitive cases swiftly.',
        'url': 'https://doj.gov.in/ftc/',
      },
      {
        'title': 'Legal Aid Clinics',
        'description':
            'Clinics established in rural and remote areas to provide free legal counseling.',
        'url': 'https://nalsa.gov.in/services/legal-aid-clinics',
      },
      {
        'title': 'Bharat Nyaya Grid (National Judicial Data Grid)',
        'description':
            'Digital repository providing real-time access to case data and statistics of all courts.',
        'url': 'https://njdg.ecourts.gov.in/',
      },
      {
        'title': 'Supreme Court e-Filing Portal',
        'description':
            'Enables lawyers and litigants to file cases online in the Supreme Court.',
        'url': 'https://main.sci.gov.in/',
      },
      {
        'title': 'Digital India Courts Programme',
        'description':
            'Part of Digital India mission to integrate technology in justice delivery.',
        'url': 'https://digitalindia.gov.in/',
      },
      {
        'title': 'National Mission for Justice Delivery and Legal Reforms',
        'description':
            'Improves legal infrastructure and judicial performance across India.',
        'url': 'https://doj.gov.in/nmjd/',
      },
      {
        'title': 'Legal Literacy Mission',
        'description':
            'Spreads awareness about rights, duties, and legal procedures among citizens.',
        'url': 'https://nalsa.gov.in/content/legal-literacy-programme',
      },
      {
        'title': 'Victim Compensation Scheme',
        'description':
            'Provides financial assistance to victims of crimes as per state norms.',
        'url': 'https://doj.gov.in/victim-compensation/',
      },
      {
        'title': 'Juvenile Justice Act Implementation',
        'description':
            'Ensures legal protection, care, and rehabilitation for children in conflict with law.',
        'url': 'https://wcd.nic.in/juvenile-justice',
      },
      {
        'title': 'Criminal Justice Reforms Programme',
        'description':
            'Focuses on modernizing investigation, prosecution, and court processes.',
        'url': 'https://doj.gov.in/',
      },
      {
        'title': 'National Judicial Academy',
        'description':
            'Provides training to judges and judicial officers to enhance efficiency and ethics.',
        'url': 'https://nja.gov.in/',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Public Safety, Law & Justice',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.grey,
      ),
      body: ListView.builder(
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return Card(
            margin: const EdgeInsets.all(10),
            color: Colors.grey.shade100,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.gavel, color: Colors.black54),
                    title: Text(
                      scheme['title']!,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Text(
                      scheme['description']!,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade800,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () =>
                          _launchURL(context, scheme['url'] ?? "https://doj.gov.in/"),
                      child: const Text(
                        "Apply Now",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
