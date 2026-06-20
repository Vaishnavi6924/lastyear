



// import 'package:flutter/material.dart';
// import 'scheme_card.dart';

// class HousingPage extends StatefulWidget {
//   const HousingPage({super.key});

//   @override
//   State<HousingPage> createState() => _HousingPageState();
// }

// class _HousingPageState extends State<HousingPage> {
//   final List<Map<String, String>> schemes = [
//     {
//       "name": "Pradhan Mantri Awas Yojana (Urban)",
//       "details": "Affordable housing for urban poor.",
//       "benefits": "Subsidized home loans.",
//       "eligibility": "Urban poor without a pucca house.",
//       "application": "Apply via PMAY portal.",
//       "documents": "Aadhaar, income certificate, land details."
//     },
//     {
//       "name": "Pradhan Mantri Awas Yojana (Rural)",
//       "details": "Housing for rural poor.",
//       "benefits": "Financial assistance for construction.",
//       "eligibility": "Rural households without house.",
//       "application": "Apply via Gram Panchayat office.",
//       "documents": "Aadhaar, income certificate."
//     },
//     {
//       "name": "Credit Linked Subsidy Scheme (CLSS)",
//       "details": "Subsidy on home loans for EWS/LIG category.",
//       "benefits": "Interest subsidy up to Rs. 2.67 lakh.",
//       "eligibility": "EWS/LIG homebuyers.",
//       "application": "Through banks and financial institutions.",
//       "documents": "Income proof, Aadhaar, property documents."
//     },
//     {
//       "name": "Affordable Housing in Partnership",
//       "details": "Private sector collaboration for affordable houses.",
//       "benefits": "Affordable homes with subsidies.",
//       "eligibility": "Eligible urban poor families.",
//       "application": "Apply via PMAY portal.",
//       "documents": "Income proof, Aadhaar, property papers."
//     },
//     {
//       "name": "Rajiv Awas Yojana",
//       "details": "Slum-free India initiative.",
//       "benefits": "Financial aid for housing slum dwellers.",
//       "eligibility": "Families living in notified slums.",
//       "application": "Through local authorities.",
//       "documents": "Proof of residence, Aadhaar."
//     },
//     // ... add 15 more schemes similarly
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Housing & Shelter", style: TextStyle(fontWeight: FontWeight.bold)),
//         backgroundColor: Colors.brown,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: schemes.length,
//         itemBuilder: (context, index) {
//           final scheme = schemes[index];
//           return SchemeCard(scheme: scheme, color: Colors.brown);
//         },
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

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
      "benefits": "Subsidized home loans under CLSS.",
      "eligibility": "Urban poor without a pucca house.",
      "application": "Online application via PMAY portal.",
      "documents": "Aadhaar, income certificate, land documents.",
      "link": "https://pmaymis.gov.in/"
    },
    {
      "name": "Pradhan Mantri Awas Yojana (Rural)",
      "details": "Provides houses for rural poor.",
      "benefits": "Financial assistance for construction.",
      "eligibility": "Rural households without a house.",
      "application": "Apply via Gram Panchayat or PMAY-G portal.",
      "documents": "Aadhaar, income certificate.",
      "link": "https://pmayg.nic.in/"
    },
    {
      "name": "Credit Linked Subsidy Scheme (CLSS)",
      "details": "Interest subsidy on home loans for EWS/LIG category.",
      "benefits": "Up to Rs. 2.67 lakh subsidy on loan interest.",
      "eligibility": "EWS/LIG home buyers under PMAY.",
      "application": "Apply through eligible banks or PMAY portal.",
      "documents": "Income proof, Aadhaar, property papers.",
      "link": "https://pmaymis.gov.in/"
    },
    {
      "name": "Affordable Housing in Partnership (AHP)",
      "details": "Public-private partnerships for affordable housing.",
      "benefits": "Subsidies and incentives for affordable homes.",
      "eligibility": "Eligible urban poor families.",
      "application": "Apply via State Housing Departments.",
      "documents": "Income proof, Aadhaar, project details.",
      "link": "https://pmaymis.gov.in/"
    },
    {
      "name": "Rajiv Awas Yojana",
      "details": "Aims to make India slum-free.",
      "benefits": "Financial assistance for slum redevelopment.",
      "eligibility": "Families living in notified slums.",
      "application": "Through local urban bodies.",
      "documents": "Residence proof, Aadhaar.",
      "link": "https://www.mhupa.gov.in/"
    },
    {
      "name": "Indira Awas Yojana",
      "details": "Provides houses to BPL families in rural areas.",
      "benefits": "Monetary assistance for construction.",
      "eligibility": "BPL rural families.",
      "application": "Apply through Gram Panchayat.",
      "documents": "BPL card, Aadhaar.",
      "link": "https://pmayg.nic.in/"
    },
    {
      "name": "State Housing Board Schemes",
      "details": "State-specific affordable housing initiatives.",
      "benefits": "Low-cost homes and loan subsidies.",
      "eligibility": "Residents of respective states.",
      "application": "Through state housing board websites.",
      "documents": "Income proof, Aadhaar.",
      "link": "https://housing.gov.in/"
    },
    {
      "name": "MHADA Lottery Scheme",
      "details": "Affordable homes through lottery system in Maharashtra.",
      "benefits": "Subsidized flats in various cities.",
      "eligibility": "Residents of Maharashtra under income limits.",
      "application": "Online registration on MHADA portal.",
      "documents": "Aadhaar, PAN, income proof.",
      "link": "https://lottery.mhada.gov.in/"
    },
    {
      "name": "Delhi Development Authority Housing Scheme",
      "details": "Affordable flats for all categories in Delhi.",
      "benefits": "Subsidized homes with proper infrastructure.",
      "eligibility": "Residents of Delhi meeting criteria.",
      "application": "Apply via DDA website.",
      "documents": "Aadhaar, income proof.",
      "link": "https://dda.gov.in/"
    },
    {
      "name": "Tamil Nadu Housing Board Scheme",
      "details": "Affordable houses for various income groups.",
      "benefits": "Low-cost housing and easy loans.",
      "eligibility": "Residents of Tamil Nadu.",
      "application": "Apply via TNHB website.",
      "documents": "Aadhaar, income proof.",
      "link": "https://tnhb.tn.gov.in/"
    },
    {
      "name": "Kerala LIFE Mission",
      "details": "Housing for homeless families in Kerala.",
      "benefits": "Free house construction for beneficiaries.",
      "eligibility": "Homeless or landless families in Kerala.",
      "application": "Apply via LIFE Mission portal.",
      "documents": "Ration card, Aadhaar.",
      "link": "https://lifemission.kerala.gov.in/"
    },
    {
      "name": "Gujarat Mukhyamantri Awas Yojana",
      "details": "Affordable housing for EWS and LIG categories.",
      "benefits": "Subsidy on home loans and cost of construction.",
      "eligibility": "EWS/LIG groups in Gujarat.",
      "application": "Apply on Gujarat Housing Board portal.",
      "documents": "Aadhaar, domicile proof, income certificate.",
      "link": "https://gujhousingboard.gujarat.gov.in/"
    },
    {
      "name": "Punjab Shehri Awas Yojana",
      "details": "Affordable homes for urban poor families.",
      "benefits": "Subsidized cost and government assistance.",
      "eligibility": "EWS families in Punjab.",
      "application": "Online application via PMIDC website.",
      "documents": "Aadhaar, residence proof.",
      "link": "https://pmidc.punjab.gov.in/"
    },
    {
      "name": "Assam Apon Ghar Scheme",
      "details": "Home loan subsidy for Assam govt employees.",
      "benefits": "Interest subsidy of 3.5%.",
      "eligibility": "Permanent Assam govt employees.",
      "application": "Apply via designated banks.",
      "documents": "Employment proof, Aadhaar.",
      "link": "https://assam.gov.in/"
    },
    {
      "name": "Andhra Pradesh Pedalandariki Illu",
      "details": "Free houses for low-income families.",
      "benefits": "Government-funded housing construction.",
      "eligibility": "Residents of Andhra Pradesh below poverty line.",
      "application": "Apply via official housing website.",
      "documents": "Aadhaar, ration card.",
      "link": "https://housing.ap.gov.in/"
    },
    {
      "name": "Odisha Biju Pucca Ghar Yojana",
      "details": "Housing for poor in rural Odisha.",
      "benefits": "Financial support for pucca houses.",
      "eligibility": "Poor families without permanent houses.",
      "application": "Through Panchayat or RH Odisha portal.",
      "documents": "BPL card, Aadhaar.",
      "link": "https://rhodisha.gov.in/"
    },
    {
      "name": "West Bengal Banglar Bari",
      "details": "Urban housing for lower-income families.",
      "benefits": "Subsidized housing in urban areas.",
      "eligibility": "Urban poor in West Bengal.",
      "application": "Online application via WB Housing Department.",
      "documents": "Aadhaar, income proof.",
      "link": "https://wbhousing.gov.in/"
    },
    {
      "name": "Uttar Pradesh Awas Vikas Parishad",
      "details": "Affordable flats under UPAVP projects.",
      "benefits": "EMI-based payment options.",
      "eligibility": "Residents of Uttar Pradesh.",
      "application": "Apply through UPAVP website.",
      "documents": "Aadhaar, PAN, income proof.",
      "link": "https://upavp.in/"
    },
    {
      "name": "Haryana Housing Board Scheme",
      "details": "Affordable homes for various income categories.",
      "benefits": "Loan subsidies and cost-effective homes.",
      "eligibility": "Residents of Haryana.",
      "application": "Apply via HBH official website.",
      "documents": "Aadhaar, income certificate.",
      "link": "https://hbh.gov.in/"
    },
    {
      "name": "Jharkhand Birsa Awas Yojana",
      "details": "Housing scheme for tribal communities.",
      "benefits": "Financial help for home construction.",
      "eligibility": "Tribal people of Jharkhand.",
      "application": "Apply via local district office.",
      "documents": "Tribal certificate, Aadhaar.",
      "link": "https://aahar.jharkhand.gov.in/"
    },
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
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Could not open the link")));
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
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: widget.color)),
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
            Text(getSelectedInfo(selectedTab),
                style: const TextStyle(fontSize: 15, height: 1.5)),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => _launchURL(widget.scheme["link"]!),
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.color,
                shape:
                    RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              icon: const Icon(Icons.open_in_new, color: Colors.white),
              label:
                  const Text("Apply Now", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 12),
            Row(
              children: List.generate(
                5,
                (i) => IconButton(
                  icon: Icon(Icons.star,
                      color: userRating >= i + 1 ? Colors.amber : Colors.grey),
                  onPressed: () => setState(() => userRating = (i + 1).toDouble()),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: const [
                _SocialIcon(icon: Icons.email, label: "Email", color: Colors.redAccent),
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
