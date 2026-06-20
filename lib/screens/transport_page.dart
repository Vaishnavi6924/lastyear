// // import 'package:flutter/material.dart';

// // class TransportPage extends StatelessWidget {
// //   final List<Map<String, String>> schemes = [
// //     {
// //       'title': 'Bharatmala Pariyojana',
// //       'description': 'A road and highway development initiative connecting India’s economic corridors.'
// //     },
// //     {
// //       'title': 'Sagarmala Project',
// //       'description': 'Promotes port-led development through modernization and connectivity.'
// //     },
// //     {
// //       'title': 'UDAN Scheme',
// //       'description': 'Makes air travel affordable and boosts regional connectivity.'
// //     },
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text('Transport & Infrastructure')),
// //       body: ListView.builder(
// //         itemCount: schemes.length,
// //         itemBuilder: (context, index) {
// //           final scheme = schemes[index];
// //           return Card(
// //             margin: const EdgeInsets.all(10),
// //             color: Colors.teal.shade50,
// //             child: ListTile(
// //               leading: const Icon(Icons.directions_car, color: Colors.teal),
// //               title: Text(scheme['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
// //               subtitle: Text(scheme['description']!),
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }


// // import 'package:flutter/material.dart';
// // import 'scheme_card.dart';

// // class TransportPage extends StatefulWidget {
// //   const TransportPage({super.key});

// //   @override
// //   State<TransportPage> createState() => _TransportPageState();
// // }

// // class _TransportPageState extends State<TransportPage> {
// //   final List<Map<String, String>> schemes = [
// //     {
// //       "name": "National Electric Mobility Mission",
// //       "details": "Promotes electric vehicles adoption.",
// //       "benefits": "Subsidy on EV purchase.",
// //       "eligibility": "Individuals or companies buying EVs.",
// //       "application": "Apply via state EV policies.",
// //       "documents": "ID proof, vehicle details."
// //     },
// //     {
// //       "name": "Pradhan Mantri Gram Sadak Yojana",
// //       "details": "Rural road development program.",
// //       "benefits": "Infrastructure development in villages.",
// //       "eligibility": "Villages without road access.",
// //       "application": "Through local Panchayats.",
// //       "documents": "Village records."
// //     },
// //     // ... add 18 more schemes similarly
// //   ];

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("Transport & Infrastructure", style: TextStyle(fontWeight: FontWeight.bold)),
// //         backgroundColor: Colors.indigo,
// //       ),
// //       body: ListView.builder(
// //         padding: const EdgeInsets.all(16),
// //         itemCount: schemes.length,
// //         itemBuilder: (context, index) {
// //           final scheme = schemes[index];
// //           return SchemeCard(scheme: scheme, color: Colors.indigo);
// //         },
// //       ),
// //     );
// //   }
// // }




// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';

// class TransportPage extends StatefulWidget {
//   const TransportPage({super.key});

//   @override
//   State<TransportPage> createState() => _TransportPageState();
// }

// class _TransportPageState extends State<TransportPage> {
//   final List<Map<String, String>> schemes = [
//     {
//       "name": "National Electric Mobility Mission (FAME India)",
//       "details": "Encourages adoption of electric and hybrid vehicles in India.",
//       "benefits": "Subsidies and incentives for EV buyers and manufacturers.",
//       "eligibility": "Individuals and companies purchasing EVs.",
//       "application": "Apply via FAME India portal.",
//       "documents": "ID proof, vehicle details.",
//       "link": "https://fame2.heavyindustry.gov.in/"
//     },
//     {
//       "name": "Pradhan Mantri Gram Sadak Yojana (PMGSY)",
//       "details": "Provides all-weather road connectivity to unconnected villages.",
//       "benefits": "Improved rural infrastructure and mobility.",
//       "eligibility": "Villages lacking road connectivity.",
//       "application": "Implemented via local Panchayats.",
//       "documents": "Village and location details.",
//       "link": "https://pmgsy.nic.in/"
//     },
//     {
//       "name": "Bharatmala Pariyojana",
//       "details": "Develops highways and economic corridors across India.",
//       "benefits": "Enhanced connectivity and reduced travel time.",
//       "eligibility": "Implemented through NHAI and MoRTH.",
//       "application": "Automatic inclusion via state proposals.",
//       "documents": "Government project approvals.",
//       "link": "https://morth.nic.in/bharatmala"
//     },
//     {
//       "name": "Sagarmala Programme",
//       "details": "Promotes port-led industrialization and coastal connectivity.",
//       "benefits": "Boosts logistics efficiency and job creation.",
//       "eligibility": "Coastal infrastructure developers.",
//       "application": "Apply through Sagarmala Development Company Ltd.",
//       "documents": "Project proposal, company documents.",
//       "link": "https://sagarmala.gov.in/"
//     },
//     {
//       "name": "UDAN (Ude Desh ka Aam Nagrik)",
//       "details": "Promotes regional air connectivity through subsidized airfares.",
//       "benefits": "Affordable air travel for citizens.",
//       "eligibility": "General public; airlines through bidding.",
//       "application": "Apply via Ministry of Civil Aviation portal.",
//       "documents": "ID proof, flight booking details.",
//       "link": "https://udan.gov.in/"
//     },
//     {
//       "name": "Smart Cities Mission",
//       "details": "Promotes sustainable and smart urban infrastructure.",
//       "benefits": "Development of smart roads, transport, and utilities.",
//       "eligibility": "Urban local bodies and citizens of selected cities.",
//       "application": "Participate via Smart Cities website.",
//       "documents": "City project proposals, ID proof.",
//       "link": "https://smartcities.gov.in/"
//     },
//     {
//       "name": "Atal Mission for Rejuvenation and Urban Transformation (AMRUT)",
//       "details": "Improves infrastructure and transport in urban areas.",
//       "benefits": "Better roads, water supply, and mobility.",
//       "eligibility": "Urban local bodies.",
//       "application": "Apply via AMRUT Mission portal.",
//       "documents": "City project documents.",
//       "link": "https://amrut.gov.in/"
//     },
//     {
//       "name": "National Highways Development Project (NHDP)",
//       "details": "Upgrades national highways for better connectivity.",
//       "benefits": "Reduced congestion and travel time.",
//       "eligibility": "Implemented through NHAI.",
//       "application": "By government agencies only.",
//       "documents": "Project proposals.",
//       "link": "https://nhai.gov.in/"
//     },
//     {
//       "name": "Delhi–Mumbai Industrial Corridor (DMIC)",
//       "details": "Develops industrial and transport infrastructure along corridor.",
//       "benefits": "Logistics and industrial growth.",
//       "eligibility": "Developers, investors, and industries.",
//       "application": "Through DMICDC official website.",
//       "documents": "Company registration, proposal.",
//       "link": "https://www.dmicdc.com/"
//     },
//     {
//       "name": "National Infrastructure Pipeline (NIP)",
//       "details": "Provides long-term infrastructure investment roadmap.",
//       "benefits": "Funding support and coordination for projects.",
//       "eligibility": "Government and private entities.",
//       "application": "Submit projects via NIP portal.",
//       "documents": "Project details, organization proof.",
//       "link": "https://indiainvestmentgrid.gov.in/"
//     },
//     {
//       "name": "Metro Rail Expansion Mission",
//       "details": "Develops metro rail networks in major cities.",
//       "benefits": "Mass rapid transport and reduced pollution.",
//       "eligibility": "Urban transport authorities.",
//       "application": "Through metro rail corporations.",
//       "documents": "Project report, approval papers.",
//       "link": "https://mohua.gov.in/"
//     },
//     {
//       "name": "Green Highways Policy",
//       "details": "Promotes tree plantation along national highways.",
//       "benefits": "Environmental benefits and employment.",
//       "eligibility": "NGOs, contractors, and state agencies.",
//       "application": "Apply through NHAI Green Highway Division.",
//       "documents": "Project proposal, registration documents.",
//       "link": "https://nhai.gov.in/"
//     },
//     {
//       "name": "Dedicated Freight Corridor Project",
//       "details": "Builds exclusive freight transport routes for efficiency.",
//       "benefits": "Reduces logistics cost and travel time.",
//       "eligibility": "Implemented by DFCCIL.",
//       "application": "Corporate participation via tenders.",
//       "documents": "Project documents.",
//       "link": "https://dfccil.com/"
//     },
//     {
//       "name": "Setu Bharatam Project",
//       "details": "Aims for bridge construction and repair across highways.",
//       "benefits": "Ensures safe and smooth transport.",
//       "eligibility": "Government bodies and contractors.",
//       "application": "Apply via NHAI tenders.",
//       "documents": "Tender documents, ID proof.",
//       "link": "https://morth.nic.in/"
//     },
//     {
//       "name": "Inland Water Transport Scheme",
//       "details": "Promotes waterway transport development in India.",
//       "benefits": "Cost-effective and eco-friendly transport.",
//       "eligibility": "Logistics operators, transport companies.",
//       "application": "Apply via IWAI official website.",
//       "documents": "Business registration, proposal.",
//       "link": "https://iwai.nic.in/"
//     },
//     {
//       "name": "Integrated Transport Hub Project",
//       "details": "Develops multi-modal logistics and transport hubs.",
//       "benefits": "Improves interconnectivity between modes of transport.",
//       "eligibility": "State governments and developers.",
//       "application": "Submit proposals through MoRTH.",
//       "documents": "Project plan, MoU.",
//       "link": "https://morth.nic.in/"
//     },
//     {
//       "name": "Electric Bus Subsidy Scheme",
//       "details": "Promotes adoption of electric buses in cities.",
//       "benefits": "Subsidies for city transport corporations.",
//       "eligibility": "Public transport authorities.",
//       "application": "Apply via FAME India portal.",
//       "documents": "Bus purchase details, ID proof.",
//       "link": "https://fame2.heavyindustry.gov.in/"
//     },
//     {
//       "name": "National Ropeways Development Programme (Parvatmala)",
//       "details": "Develops ropeways in hilly areas for tourism and transport.",
//       "benefits": "Boosts connectivity and tourism.",
//       "eligibility": "State governments and private developers.",
//       "application": "Apply via MoRTH portal.",
//       "documents": "Project proposal, feasibility study.",
//       "link": "https://morth.nic.in/"
//     },
//     {
//       "name": "PM Gati Shakti – National Master Plan",
//       "details": "Integrates infrastructure planning across ministries.",
//       "benefits": "Faster project completion and reduced logistics cost.",
//       "eligibility": "Government agencies and investors.",
//       "application": "Submit projects via PM Gati Shakti portal.",
//       "documents": "Project documents, ID proof.",
//       "link": "https://pmgati.gov.in/"
//     },
//     {
//       "name": "Public Transport Modernization Scheme",
//       "details": "Encourages modernization of buses and infrastructure.",
//       "benefits": "Subsidy for bus upgrades and depots.",
//       "eligibility": "Transport corporations and municipalities.",
//       "application": "Apply via Ministry of Road Transport portal.",
//       "documents": "Fleet details, ID proof.",
//       "link": "https://morth.nic.in/"
//     },
//   ];

//   Future<void> _launchURL(String url) async {
//     final Uri uri = Uri.parse(url);
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri, mode: LaunchMode.externalApplication);
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Could not open $url")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Transport & Infrastructure",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.indigo,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: schemes.length,
//         itemBuilder: (context, index) {
//           final scheme = schemes[index];
//           return Card(
//             color: Colors.indigo.shade50,
//             margin: const EdgeInsets.symmetric(vertical: 10),
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(scheme["name"]!,
//                       style: const TextStyle(
//                           fontSize: 18, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 6),
//                   Text(scheme["details"]!),
//                   Text("Benefits: ${scheme["benefits"]}"),
//                   Text("Eligibility: ${scheme["eligibility"]}"),
//                   Text("Documents: ${scheme["documents"]}"),
//                   const SizedBox(height: 10),
//                   Center(
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.indigo),
//                       onPressed: () => _launchURL(scheme["link"]!),
//                       child: const Text("Apply Now",
//                           style: TextStyle(color: Colors.white)),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }





import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class TransportPage extends StatefulWidget {
  const TransportPage({super.key});

  @override
  State<TransportPage> createState() => _TransportPageState();
}

class _TransportPageState extends State<TransportPage> {
  final List<Map<String, String>> schemes = [
    {
      "name": "National Electric Mobility Mission (FAME India)",
      "details": "Encourages adoption of electric and hybrid vehicles in India.",
      "benefits": "Subsidies and incentives for EV buyers and manufacturers.",
      "eligibility": "Individuals and companies purchasing EVs.",
      "application": "Apply via FAME India portal.",
      "documents": "ID proof, vehicle details.",
      "link": "https://fame2.heavyindustry.gov.in/"
    },
    {
      "name": "Pradhan Mantri Gram Sadak Yojana (PMGSY)",
      "details": "Provides all-weather road connectivity to unconnected villages.",
      "benefits": "Improved rural infrastructure and mobility.",
      "eligibility": "Villages lacking road connectivity.",
      "application": "Implemented via local Panchayats.",
      "documents": "Village and location details.",
      "link": "https://pmgsy.nic.in/"
    },
    {
      "name": "Bharatmala Pariyojana",
      "details": "Develops highways and economic corridors across India.",
      "benefits": "Enhanced connectivity and reduced travel time.",
      "eligibility": "Implemented through NHAI and MoRTH.",
      "application": "Automatic inclusion via state proposals.",
      "documents": "Government project approvals.",
      "link": "https://morth.nic.in/bharatmala"
    },
    {
      "name": "Sagarmala Programme",
      "details": "Promotes port-led industrialization and coastal connectivity.",
      "benefits": "Boosts logistics efficiency and job creation.",
      "eligibility": "Coastal infrastructure developers.",
      "application": "Apply through Sagarmala Development Company Ltd.",
      "documents": "Project proposal, company documents.",
      "link": "https://sagarmala.gov.in/"
    },
    {
      "name": "UDAN (Ude Desh ka Aam Nagrik)",
      "details": "Promotes regional air connectivity through subsidized airfares.",
      "benefits": "Affordable air travel for citizens.",
      "eligibility": "General public; airlines through bidding.",
      "application": "Apply via Ministry of Civil Aviation portal.",
      "documents": "ID proof, flight booking details.",
      "link": "https://udan.gov.in/"
    },
    {
      "name": "Smart Cities Mission",
      "details": "Promotes sustainable and smart urban infrastructure.",
      "benefits": "Development of smart roads, transport, and utilities.",
      "eligibility": "Urban local bodies and citizens of selected cities.",
      "application": "Participate via Smart Cities website.",
      "documents": "City project proposals, ID proof.",
      "link": "https://smartcities.gov.in/"
    },
    {
      "name": "Atal Mission for Rejuvenation and Urban Transformation (AMRUT)",
      "details": "Improves infrastructure and transport in urban areas.",
      "benefits": "Better roads, water supply, and mobility.",
      "eligibility": "Urban local bodies.",
      "application": "Apply via AMRUT Mission portal.",
      "documents": "City project documents.",
      "link": "https://amrut.gov.in/"
    },
    {
      "name": "Dedicated Freight Corridor Project",
      "details": "Builds exclusive freight transport routes for efficiency.",
      "benefits": "Reduces logistics cost and travel time.",
      "eligibility": "Implemented by DFCCIL.",
      "application": "Corporate participation via tenders.",
      "documents": "Project documents.",
      "link": "https://dfccil.com/"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Transport & Infrastructure Schemes",
            style: TextStyle(fontWeight: FontWeight.bold)),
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

class SchemeCard extends StatefulWidget {
  final Map<String, String> scheme;
  final Color color;
  const SchemeCard({required this.scheme, required this.color, super.key});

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

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Could not open the link")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.scheme["name"]!,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: widget.color,
              ),
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  tabs.length,
                  (index) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(tabs[index]),
                      selected: selectedTab == index,
                      onSelected: (val) {
                        setState(() => selectedTab = index);
                      },
                      selectedColor: widget.color,
                      backgroundColor: Colors.grey.shade200,
                      labelStyle: TextStyle(
                        color:
                            selectedTab == index ? Colors.white : Colors.black87,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              getSelectedInfo(selectedTab),
              style: const TextStyle(fontSize: 15, height: 1.5),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => _launchURL(widget.scheme["link"]!),
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.color,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              icon: const Icon(Icons.open_in_new, color: Colors.white),
              label:
                  const Text("Apply Now", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 12),
            Row(
              children: List.generate(5, (i) {
                final starIndex = i + 1;
                return IconButton(
                  onPressed: () =>
                      setState(() => userRating = starIndex.toDouble()),
                  icon: Icon(
                    Icons.star,
                    color: userRating >= starIndex
                        ? Colors.amber
                        : Colors.grey.shade400,
                  ),
                );
              }),
            ),
            const SizedBox(height: 8),
            Row(
              children: const [
                _SocialIcon(
                    icon: Icons.email, label: "Email", color: Colors.redAccent),
                _SocialIcon(
                    icon: FontAwesomeIcons.facebook,
                    label: "Facebook",
                    color: Colors.blue),
                _SocialIcon(
                    icon: FontAwesomeIcons.whatsapp,
                    label: "WhatsApp",
                    color: Colors.green),
                _SocialIcon(
                    icon: FontAwesomeIcons.linkedin,
                    label: "LinkedIn",
                    color: Colors.blueAccent),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String getSelectedInfo(int index) {
    switch (index) {
      case 0:
        return widget.scheme["details"]!;
      case 1:
        return widget.scheme["benefits"]!;
      case 2:
        return widget.scheme["eligibility"]!;
      case 3:
        return widget.scheme["application"]!;
      case 4:
        return widget.scheme["documents"]!;
      default:
        return "";
    }
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _SocialIcon(
      {required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
