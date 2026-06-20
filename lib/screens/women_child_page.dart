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



// import 'package:flutter/material.dart';
// import 'scheme_card.dart';

// class WomenChildPage extends StatefulWidget {
//   const WomenChildPage({super.key});

//   @override
//   State<WomenChildPage> createState() => _WomenChildPageState();
// }

// class _WomenChildPageState extends State<WomenChildPage> {
//   final List<Map<String, String>> schemes = [
//     {
//       "name": "Beti Bachao Beti Padhao",
//       "details": "Promotes girl child education and protection.",
//       "benefits": "Awareness campaigns, incentives.",
//       "eligibility": "Families with girl child.",
//       "application": "Apply through local authorities.",
//       "documents": "Birth certificate, Aadhaar."
//     },
//     {
//       "name": "One Stop Centre Scheme",
//       "details": "Support for women affected by violence.",
//       "benefits": "Counselling, medical aid, legal assistance.",
//       "eligibility": "Women victims of violence.",
//       "application": "Apply via One Stop Centres.",
//       "documents": "ID proof, FIR or complaint."
//     },
//     // ... add 18 more schemes similarly
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Women & Child Welfare", style: TextStyle(fontWeight: FontWeight.bold)),
//         backgroundColor: Colors.pinkAccent,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: schemes.length,
//         itemBuilder: (context, index) {
//           final scheme = schemes[index];
//           return SchemeCard(scheme: scheme, color: Colors.pinkAccent);
//         },
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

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
      "benefits": "Awareness campaigns, financial incentives.",
      "eligibility": "Families with girl child.",
      "application": "Apply online via WCD official site.",
      "documents": "Birth certificate, Aadhaar.",
      "link": "https://wcd.nic.in/bbbp-schemes"
    },
    {
      "name": "One Stop Centre Scheme",
      "details": "Support for women affected by violence.",
      "benefits": "Counselling, medical aid, legal assistance.",
      "eligibility": "Women victims of violence.",
      "application": "Submit application at OSC centers.",
      "documents": "ID proof, FIR or complaint.",
      "link": "https://wcd.nic.in/osc/"
    },
    {
      "name": "Pradhan Mantri Matru Vandana Yojana",
      "details": "Maternity benefit program for pregnant women.",
      "benefits": "Cash incentive of ₹5,000 for first live birth.",
      "eligibility": "Pregnant and lactating women.",
      "application": "Apply via PMMVY official website.",
      "documents": "Aadhaar, pregnancy certificate, bank details.",
      "link": "https://pmmvy.nic.in/"
    },
    {
      "name": "POSHAN Abhiyaan",
      "details": "Improves nutritional outcomes for women and children.",
      "benefits": "Nutritional monitoring and awareness programs.",
      "eligibility": "Women, adolescent girls, and children.",
      "application": "Register via Poshan portal.",
      "documents": "Aadhaar, health records.",
      "link": "https://poshanabhiyaan.gov.in/"
    },
    {
      "name": "Swadhar Greh Scheme",
      "details": "Provides shelter and rehabilitation for destitute women.",
      "benefits": "Accommodation, counselling, and training.",
      "eligibility": "Women in distress or without family support.",
      "application": "Apply through district WCD offices.",
      "documents": "Aadhaar, police verification.",
      "link": "https://wcd.nic.in/schemes/swadhar-greh-scheme"
    },
    {
      "name": "Ujjawala Scheme",
      "details": "Prevents trafficking and rehabilitates victims.",
      "benefits": "Shelter, counselling, and vocational training.",
      "eligibility": "Women rescued from trafficking.",
      "application": "Apply via NGOs or WCD.",
      "documents": "ID proof, FIR, NGO verification.",
      "link": "https://wcd.nic.in/ujjawala-scheme"
    },
    {
      "name": "Mahila Shakti Kendra",
      "details": "Empowers women through community participation.",
      "benefits": "Skill development and digital literacy.",
      "eligibility": "Women in rural areas.",
      "application": "Register through local centers.",
      "documents": "Aadhaar, domicile certificate.",
      "link": "https://wcd.nic.in/schemes/mahila-shakti-kendra"
    },
    {
      "name": "Working Women Hostel Scheme",
      "details": "Provides safe accommodation for working women.",
      "benefits": "Affordable hostel facilities.",
      "eligibility": "Working women or trainees.",
      "application": "Apply via WCD official site.",
      "documents": "Employment proof, Aadhaar.",
      "link": "https://wcd.nic.in/schemes/working-women-hostel"
    },
    {
      "name": "STEP Scheme",
      "details": "Training and employment for women.",
      "benefits": "Skill development and entrepreneurship support.",
      "eligibility": "Women above 16 years.",
      "application": "Apply online via WCD portal.",
      "documents": "Aadhaar, income certificate.",
      "link": "https://wcd.nic.in/schemes/support-training-and-employment-programme-women-step"
    },
    {
      "name": "National Creche Scheme",
      "details": "Daycare facilities for children of working mothers.",
      "benefits": "Safe daycare and meals.",
      "eligibility": "Children (6 months to 6 years).",
      "application": "Apply via NGO or WCD portal.",
      "documents": "Mother’s ID proof, child’s birth certificate.",
      "link": "https://wcd.nic.in/schemes/national-creche-scheme"
    },
    {
      "name": "Nirbhaya Fund",
      "details": "Supports women safety initiatives.",
      "benefits": "Funds for women safety infrastructure.",
      "eligibility": "Government agencies and NGOs.",
      "application": "Submit proposal online.",
      "documents": "Project proposal, NGO registration.",
      "link": "https://wcd.nic.in/schemes/nirbhaya"
    },
    {
      "name": "Sukanya Samriddhi Yojana",
      "details": "Savings scheme for girl child.",
      "benefits": "High interest and tax benefits.",
      "eligibility": "Parents of girl child below 10 years.",
      "application": "Open account at post office or bank.",
      "documents": "Birth certificate, Aadhaar, bank details.",
      "link": "https://www.india.gov.in/sukanya-samriddhi-yojana"
    },
    {
      "name": "Janani Suraksha Yojana",
      "details": "Promotes institutional deliveries.",
      "benefits": "Cash assistance for hospital delivery.",
      "eligibility": "Pregnant women below poverty line.",
      "application": "Register at local health centers.",
      "documents": "Aadhaar, pregnancy certificate.",
      "link": "https://nhm.gov.in/index1.php?lang=1&level=3&sublinkid=841&lid=309"
    },
    {
      "name": "Kishori Shakti Yojana",
      "details": "Empowers adolescent girls.",
      "benefits": "Nutrition, education, and life skills.",
      "eligibility": "Girls aged 11–18 years.",
      "application": "Apply via Anganwadi centers.",
      "documents": "Birth certificate, school ID.",
      "link": "https://wcd.nic.in/schemes/kishori-shakti-yojana"
    },
    {
      "name": "Rashtriya Mahila Kosh",
      "details": "Microfinance support for women entrepreneurs.",
      "benefits": "Low-interest loans for self-help groups.",
      "eligibility": "Women self-help groups.",
      "application": "Apply online via RMK portal.",
      "documents": "Group registration, Aadhaar.",
      "link": "https://rmk.nic.in/"
    },
    {
      "name": "Mahila Police Volunteers",
      "details": "Connects police and communities for women safety.",
      "benefits": "Monthly honorarium and training.",
      "eligibility": "Women above 21 years.",
      "application": "Apply via WCD and police department.",
      "documents": "Aadhaar, education certificate.",
      "link": "https://wcd.nic.in/schemes/mahila-police-volunteer"
    },
    {
      "name": "Gender Budgeting Scheme",
      "details": "Promotes gender equality in governance.",
      "benefits": "Funding for gender projects.",
      "eligibility": "Govt. departments and NGOs.",
      "application": "Submit proposals online.",
      "documents": "Proposal and organization details.",
      "link": "https://wcd.nic.in/schemes/gender-budgeting-scheme"
    },
    {
      "name": "Balika Samriddhi Yojana",
      "details": "Encourages education of girl child.",
      "benefits": "Cash incentive for school-going girls.",
      "eligibility": "Girl child born after 1997.",
      "application": "Apply through Anganwadi centers.",
      "documents": "Birth certificate, school ID.",
      "link": "https://wcd.nic.in/schemes/balika-samriddhi-yojana"
    },
    {
      "name": "Support to Training and Employment Programme (STEP)",
      "details": "Provides training for women’s employment.",
      "benefits": "Skill enhancement and job opportunities.",
      "eligibility": "Women aged 16 and above.",
      "application": "Apply through STEP portal.",
      "documents": "Aadhaar, qualification certificate.",
      "link": "https://wcd.nic.in/schemes/support-training-and-employment-programme-women-step"
    },
    {
      "name": "Pradhan Mantri Mahila Shakti Kendra",
      "details": "Empowers rural women via community centers.",
      "benefits": "Digital literacy and awareness programs.",
      "eligibility": "Rural women.",
      "application": "Register at Mahila Shakti Kendra.",
      "documents": "Aadhaar, domicile certificate.",
      "link": "https://wcd.nic.in/schemes/mahila-shakti-kendra"
    },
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
  final List<String> tabs = ["Details", "Benefits", "Eligibility", "Application Process", "Documents"];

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
            Text(widget.scheme["name"]!,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: widget.color)),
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
                      onSelected: (val) => setState(() => selectedTab = index),
                      selectedColor: widget.color,
                      backgroundColor: Colors.grey.shade200,
                      labelStyle: TextStyle(
                        color: selectedTab == index ? Colors.white : Colors.black87,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(getSelectedInfo(selectedTab), style: const TextStyle(fontSize: 15, height: 1.5)),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => _launchURL(widget.scheme["link"]!),
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.color,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              icon: const Icon(Icons.open_in_new, color: Colors.white),
              label: const Text("Apply Now", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 12),
            Row(
              children: List.generate(5, (i) {
                final starIndex = i + 1;
                return IconButton(
                  onPressed: () => setState(() => userRating = starIndex.toDouble()),
                  icon: Icon(Icons.star,
                      color: userRating >= starIndex ? Colors.amber : Colors.grey),
                );
              }),
            ),
            const SizedBox(height: 8),
            Row(
              children: const [
                _SocialIcon(icon: Icons.email, label: "Email", color: Colors.redAccent),
                _SocialIcon(icon: FontAwesomeIcons.facebook, label: "Facebook", color: Colors.blue),
                _SocialIcon(icon: FontAwesomeIcons.whatsapp, label: "WhatsApp", color: Colors.green),
                _SocialIcon(icon: FontAwesomeIcons.linkedin, label: "LinkedIn", color: Colors.blueAccent),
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

  const _SocialIcon({required this.icon, required this.label, required this.color});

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
