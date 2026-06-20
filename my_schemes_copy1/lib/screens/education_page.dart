// import 'package:flutter/material.dart';

// class EducationPage extends StatelessWidget {
//   final List<Map<String, String>> schemes = [
//     {
//       'title': 'National Scholarship Portal',
//       'description': 'One-stop platform for scholarships offered by central and state governments for students.'
//     },
//     {
//       'title': 'Samagra Shiksha Abhiyan',
//       'description': 'Integrated scheme for school education from pre-school to class 12.'
//     },
//     {
//       'title': 'Mid-Day Meal Scheme',
//       'description': 'Provides free lunch to students in government schools to improve nutrition and attendance.'
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Education Schemes')),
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
//           color: Colors.blue.shade50,
//           child: ListTile(
//             leading: const Icon(Icons.school, color: Colors.blue),
//             title: Text(scheme['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
//             subtitle: Text(scheme['description']!),
//           ),
//         );
//       },
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// class EducationPage extends StatelessWidget {
//   final List<Map<String, String>> schemes = [
//     {
//       'title': 'Sarva Shiksha Abhiyan',
//       'details': 'Universalization of elementary education for children.',
//       'benefits': 'Free education and improved school facilities.',
//       'eligibility': 'Children aged 6-14 years.',
//       'application': 'Apply through local schools or government portal.',
//       'documents': 'Birth Certificate, Address Proof, School ID'
//     },
//     {
//       'title': 'Mid Day Meal Scheme',
//       'details': 'Provides free meals in government schools.',
//       'benefits': 'Healthy meals and increased enrollment.',
//       'eligibility': 'All school children in government schools.',
//       'application': 'Automatically through schools.',
//       'documents': 'School ID'
//     },
//     {
//       'title': 'PM Scholarship Scheme',
//       'details': 'Financial assistance for higher education.',
//       'benefits': 'Monthly stipend for eligible students.',
//       'eligibility': 'Meritorious students from minority communities.',
//       'application': 'Online via PMSS portal.',
//       'documents': 'Mark sheets, Income certificate, Bank account'
//     },
//     // Add 17 more schemes here...
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Education Schemes'),
//         backgroundColor: Colors.blue,
//       ),
//       body: ListView.builder(
//         itemCount: schemes.length,
//         itemBuilder: (context, index) {
//           final scheme = schemes[index];
//           return SchemeCard(scheme: scheme);
//         },
//       ),
//     );
//   }
// }

// class SchemeCard extends StatefulWidget {
//   final Map<String, String> scheme;
//   const SchemeCard({super.key, required this.scheme});

//   @override
//   State<SchemeCard> createState() => _SchemeCardState();
// }

// class _SchemeCardState extends State<SchemeCard> {
//   int selectedTab = 0;
//   double userRating = 0;

//   final List<String> tabs = [
//     "Details",
//     "Benefits",
//     "Eligibility",
//     "Application Process",
//     "Documents"
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.all(10),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       elevation: 3,
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//           Text(widget.scheme['title']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           const SizedBox(height: 8),
//           Text(widget.scheme['details']!, style: const TextStyle(color: Colors.black87)),
//           const SizedBox(height: 12),

//           // Tab Row
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               children: List.generate(tabs.length, (index) {
//                 return Padding(
//                   padding: const EdgeInsets.only(right: 8),
//                   child: ChoiceChip(
//                     label: Text(tabs[index]),
//                     selected: selectedTab == index,
//                     onSelected: (val) => setState(() => selectedTab = index),
//                     selectedColor: Colors.blue,
//                     backgroundColor: Colors.grey.shade200,
//                     labelStyle: TextStyle(color: selectedTab == index ? Colors.white : Colors.black87),
//                   ),
//                 );
//               }),
//             ),
//           ),
//           const SizedBox(height: 12),

//           // Tab Info
//           AnimatedSwitcher(
//             duration: const Duration(milliseconds: 300),
//             child: Text(
//               selectedTab == 0
//                   ? widget.scheme['details']!
//                   : selectedTab == 1
//                       ? widget.scheme['benefits']!
//                       : selectedTab == 2
//                           ? widget.scheme['eligibility']!
//                           : selectedTab == 3
//                               ? widget.scheme['application']!
//                               : widget.scheme['documents']!,
//               key: ValueKey(selectedTab),
//               style: const TextStyle(fontSize: 14, height: 1.5),
//             ),
//           ),

//           const SizedBox(height: 16),
//           Row(
//             children: List.generate(5, (i) {
//               final starIndex = i + 1;
//               return IconButton(
//                 onPressed: () => setState(() => userRating = starIndex.toDouble()),
//                 icon: Icon(Icons.star, color: userRating >= starIndex ? Colors.amber : Colors.grey),
//               );
//             }),
//           ),
//           const SizedBox(height: 12),
//           Row(
//             children: const [
//               _SocialIcon(icon: Icons.email, label: "Email", color: Colors.redAccent),
//               _SocialIcon(icon: FontAwesomeIcons.facebook, label: "Facebook", color: Colors.blue),
//               _SocialIcon(icon: FontAwesomeIcons.whatsapp, label: "WhatsApp", color: Colors.green),
//               _SocialIcon(icon: FontAwesomeIcons.linkedin, label: "LinkedIn", color: Colors.blueAccent),
//             ],
//           ),
//         ]),
//       ),
//     );
//   }
// }

// class _SocialIcon extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final Color color;

//   const _SocialIcon({required this.icon, required this.label, required this.color});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(right: 16),
//       child: Column(
//         children: [
//           CircleAvatar(backgroundColor: color.withOpacity(0.1), child: Icon(icon, color: color)),
//           const SizedBox(height: 4),
//           Text(label, style: const TextStyle(fontSize: 12)),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class EducationPage extends StatelessWidget {
  final List<Map<String, String>> schemes = [
    {
      'title': 'Sarva Shiksha Abhiyan',
      'details': 'Universalization of elementary education for children.',
      'benefits': 'Free education and improved school facilities.',
      'eligibility': 'Children aged 6-14 years.',
      'application': 'Apply through local schools or government portal.',
      'documents': 'Birth Certificate, Address Proof, School ID'
    },
    {
      'title': 'Mid Day Meal Scheme',
      'details': 'Provides free meals in government schools.',
      'benefits': 'Healthy meals and increased enrollment.',
      'eligibility': 'All school children in government schools.',
      'application': 'Automatically through schools.',
      'documents': 'School ID'
    },
    {
      'title': 'PM Scholarship Scheme',
      'details': 'Financial assistance for higher education.',
      'benefits': 'Monthly stipend for eligible students.',
      'eligibility': 'Meritorious students from minority communities.',
      'application': 'Online via PMSS portal.',
      'documents': 'Mark sheets, Income certificate, Bank account'
    },
    {
      'title': 'National Means Cum Merit Scholarship',
      'details': 'Scholarships for meritorious students of class 8.',
      'benefits': 'Financial assistance till class 12.',
      'eligibility': 'Class 8 students with required marks.',
      'application': 'Apply online via official portal.',
      'documents': 'Mark sheets, School certificate, ID'
    },
    {
      'title': 'RTE Act 2009',
      'details': 'Right to Free and Compulsory Education.',
      'benefits': 'Free education for children aged 6-14.',
      'eligibility': 'Children in age group 6-14 years.',
      'application': 'Admission through local schools.',
      'documents': 'Birth Certificate, Address proof'
    },
    {
      'title': 'National Scholarship Portal',
      'details': 'Centralized platform for scholarships.',
      'benefits': 'Access to multiple scholarships at once.',
      'eligibility': 'Varies per scholarship.',
      'application': 'Online via NSP portal.',
      'documents': 'Varies per scheme'
    },
    {
      'title': 'PM Poshan Scheme',
      'details': 'Provides nutrition to students.',
      'benefits': 'Balanced meals for school children.',
      'eligibility': 'Students in government schools.',
      'application': 'Through school administration.',
      'documents': 'School ID'
    },
    {
      'title': 'AICTE Scholarship',
      'details': 'Financial assistance for technical students.',
      'benefits': 'Stipend during study period.',
      'eligibility': 'Students enrolled in AICTE approved colleges.',
      'application': 'Online via AICTE portal.',
      'documents': 'College ID, Mark sheets'
    },
    {
      'title': 'UP Scholarship for Minorities',
      'details': 'Scholarships for minority students.',
      'benefits': 'Financial aid for tuition and books.',
      'eligibility': 'Minority community students.',
      'application': 'Online via state portal.',
      'documents': 'Mark sheets, Caste certificate'
    },
    {
      'title': 'Central Sector Scheme of Scholarship',
      'details': 'Merit-based scholarships for higher secondary.',
      'benefits': 'Monthly stipend for 2 years.',
      'eligibility': 'Top 10% students of class 12.',
      'application': 'Online application.',
      'documents': 'Mark sheets, Bank details'
    },
    {
      'title': 'Post Matric Scholarship for SC',
      'details': 'Scholarship for SC students in higher studies.',
      'benefits': 'Financial support till degree completion.',
      'eligibility': 'SC category students.',
      'application': 'State online portal.',
      'documents': 'Caste certificate, Mark sheets'
    },
    {
      'title': 'Post Matric Scholarship for ST',
      'details': 'Scholarship for ST students in higher studies.',
      'benefits': 'Financial support till degree completion.',
      'eligibility': 'ST category students.',
      'application': 'State online portal.',
      'documents': 'Caste certificate, Mark sheets'
    },
    {
      'title': 'Post Matric Scholarship for OBC',
      'details': 'Scholarship for OBC students in higher studies.',
      'benefits': 'Financial support till degree completion.',
      'eligibility': 'OBC category students.',
      'application': 'State online portal.',
      'documents': 'Caste certificate, Mark sheets'
    },
    {
      'title': 'Kishore Vaigyanik Protsahan Yojana',
      'details': 'Scholarship for science students.',
      'benefits': 'Stipend for research students.',
      'eligibility': 'Class 11-12 students interested in science.',
      'application': 'Online via KVPY portal.',
      'documents': 'Mark sheets, ID'
    },
    {
      'title': 'National Talent Search Exam',
      'details': 'Scholarship for meritorious students.',
      'benefits': 'Financial support for studies.',
      'eligibility': 'Students appearing for NTSE.',
      'application': 'Online registration.',
      'documents': 'Mark sheets, ID'
    },
    {
      'title': 'Jawahar Navodaya Vidyalaya',
      'details': 'Residential schools for talented rural children.',
      'benefits': 'Free education and boarding.',
      'eligibility': 'Rural children selected via test.',
      'application': 'Online entrance test.',
      'documents': 'Birth Certificate, ID'
    },
    {
      'title': 'Pre Matric Scholarship for Minorities',
      'details': 'Scholarship for minority students till class 10.',
      'benefits': 'Financial aid for tuition and books.',
      'eligibility': 'Minority students below class 10.',
      'application': 'Online state portal.',
      'documents': 'Caste certificate, Mark sheets'
    },
    {
      'title': 'E-Pathshala Initiative',
      'details': 'Digital learning for students.',
      'benefits': 'Free access to e-books and study material.',
      'eligibility': 'All students.',
      'application': 'Online platform.',
      'documents': 'None'
    },
    {
      'title': 'Vidya Lakshmi Portal',
      'details': 'Education loans for students.',
      'benefits': 'Loan for higher education.',
      'eligibility': 'Students seeking education loans.',
      'application': 'Online via portal.',
      'documents': 'Admission letter, ID, Bank details'
    },
    {
      'title': 'National Digital Library of India',
      'details': 'Access to books and educational resources.',
      'benefits': 'Free online library.',
      'eligibility': 'All students and researchers.',
      'application': 'Register online.',
      'documents': 'None'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Education Schemes'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return SchemeCard(scheme: scheme, color: Colors.blue,);
        },
      ),
    );
  }
}

class SchemeCard extends StatefulWidget {
  final Map<String, String> scheme;
  const SchemeCard({super.key, required this.scheme, required MaterialColor color});

  @override
  State<SchemeCard> createState() => _SchemeCardState();
}

class _SchemeCardState extends State<SchemeCard> {
  int selectedTab = 0;
  double userRating = 0;

  final List<String> tabs = [
    "Details",
    "Benefits",
    "Eligibility",
    "Application Process",
    "Documents"
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(widget.scheme['title']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(widget.scheme['details']!, style: const TextStyle(color: Colors.black87)),
          const SizedBox(height: 12),

          // Tab Row
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(tabs.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(tabs[index]),
                    selected: selectedTab == index,
                    onSelected: (val) => setState(() => selectedTab = index),
                    selectedColor: Colors.blue,
                    backgroundColor: Colors.grey.shade200,
                    labelStyle: TextStyle(color: selectedTab == index ? Colors.white : Colors.black87),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 12),

          // Tab Info
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(
              selectedTab == 0
                  ? widget.scheme['details']!
                  : selectedTab == 1
                      ? widget.scheme['benefits']!
                      : selectedTab == 2
                          ? widget.scheme['eligibility']!
                          : selectedTab == 3
                              ? widget.scheme['application']!
                              : widget.scheme['documents']!,
              key: ValueKey(selectedTab),
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),
          ),

          const SizedBox(height: 16),
          Row(
            children: List.generate(5, (i) {
              final starIndex = i + 1;
              return IconButton(
                onPressed: () => setState(() => userRating = starIndex.toDouble()),
                icon: Icon(Icons.star, color: userRating >= starIndex ? Colors.amber : Colors.grey),
              );
            }),
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              _SocialIcon(icon: Icons.email, label: "Email", color: Colors.redAccent),
              _SocialIcon(icon: FontAwesomeIcons.facebook, label: "Facebook", color: Colors.blue),
              _SocialIcon(icon: FontAwesomeIcons.whatsapp, label: "WhatsApp", color: Colors.green),
              _SocialIcon(icon: FontAwesomeIcons.linkedin, label: "LinkedIn", color: Colors.blueAccent),
            ],
          ),
        ]),
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _SocialIcon({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          CircleAvatar(backgroundColor: color.withOpacity(0.1), child: Icon(icon, color: color)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
