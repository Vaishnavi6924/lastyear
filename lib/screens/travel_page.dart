import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class TravelPage extends StatefulWidget {
  const TravelPage({super.key});

  @override
  State<TravelPage> createState() => _TravelPageState();
}

class _TravelPageState extends State<TravelPage> {
  final List<Map<String, String>> schemes = [
    {
      "name": "Incredible India Tourism Campaign",
      "details": "Promotes domestic and international tourism under the Incredible India brand.",
      "benefits": "Marketing support, tourism awareness, and international promotion.",
      "eligibility": "Tourism operators and Indian citizens.",
      "application": "Apply via Ministry of Tourism.",
      "documents": "Business registration, ID proof.",
      "link": "https://www.incredibleindia.org/"
    },
    {
      "name": "Swadesh Darshan Scheme",
      "details": "Integrated development of theme-based tourist circuits in India.",
      "benefits": "Infrastructure development and tourism promotion.",
      "eligibility": "Tourist sites and state tourism departments.",
      "application": "Apply via Ministry of Tourism portal.",
      "documents": "Project proposal, state NOC.",
      "link": "https://tourism.gov.in/schemes/schemes-and-guidelines/swadesh-darshan-scheme"
    },
    {
      "name": "PRASHAD Scheme",
      "details": "Pilgrimage Rejuvenation and Spiritual Heritage Augmentation Drive.",
      "benefits": "Development of religious and heritage destinations.",
      "eligibility": "Religious tourism sites nominated by states.",
      "application": "Through state tourism departments.",
      "documents": "Project report, government approvals.",
      "link": "https://tourism.gov.in/prashad-scheme"
    },
    {
      "name": "Dekho Apna Desh Initiative",
      "details": "Encourages citizens to travel within India.",
      "benefits": "Discounts, challenges, and recognition for domestic travelers.",
      "eligibility": "All Indian citizens.",
      "application": "Register and participate via official portal.",
      "documents": "Aadhaar or ID proof.",
      "link": "https://www.dekhoapnadesh.in/"
    },
    {
      "name": "Adopt a Heritage Project",
      "details": "Encourages private sector to develop and maintain heritage sites.",
      "benefits": "Brand visibility and partnership with the government.",
      "eligibility": "Corporate entities and NGOs.",
      "application": "Apply via Ministry of Tourism website.",
      "documents": "Proposal, registration certificate.",
      "link": "https://tourism.gov.in/adopt-heritage-project"
    },
    {
      "name": "Incredible India Tourist Facilitator Programme (IITF)",
      "details": "Online training for individuals to become certified tourist guides.",
      "benefits": "Certification and employment opportunities in tourism.",
      "eligibility": "Indian citizens aged 18 and above.",
      "application": "Apply online via IITF portal.",
      "documents": "ID proof, educational certificates.",
      "link": "https://iitf.gov.in/"
    },
    {
      "name": "HRIDAY Scheme",
      "details": "Preserves and revitalizes heritage cities.",
      "benefits": "Infrastructure improvement and cultural promotion.",
      "eligibility": "Heritage cities identified by the government.",
      "application": "Through Ministry of Housing and Urban Affairs.",
      "documents": "City heritage plan, approval documents.",
      "link": "https://mohua.gov.in/"
    },
    {
      "name": "Rural Tourism Development Scheme",
      "details": "Promotes rural tourism and local livelihood generation.",
      "benefits": "Infrastructure support and marketing.",
      "eligibility": "Villages with tourism potential.",
      "application": "Apply through district tourism office.",
      "documents": "Village approval, local council resolution.",
      "link": "https://tourism.gov.in/"
    },
    {
      "name": "Eco-Tourism Promotion Scheme",
      "details": "Supports eco-friendly and sustainable tourism projects.",
      "benefits": "Funding and technical support.",
      "eligibility": "Eco-lodges, NGOs, and entrepreneurs.",
      "application": "Apply via state tourism boards.",
      "documents": "Environmental clearance, project report.",
      "link": "https://tourism.gov.in/"
    },
    {
      "name": "North East India Tourism Development",
      "details": "Promotes tourism in the North Eastern region of India.",
      "benefits": "Infrastructure, training, and marketing.",
      "eligibility": "States in the North East region.",
      "application": "Apply via NEC or Ministry of Tourism.",
      "documents": "Project proposal, NOC.",
      "link": "https://ner.gov.in/"
    },
    {
      "name": "Incredible India Tourist Helpline",
      "details": "24x7 multilingual helpline for tourists in India.",
      "benefits": "Assistance, safety, and travel support.",
      "eligibility": "All tourists in India.",
      "application": "Not applicable (public service).",
      "documents": "None.",
      "link": "https://tourism.gov.in/"
    },
    {
      "name": "Heritage Trail Development Scheme",
      "details": "Develops heritage trails across major tourist cities.",
      "benefits": "Increased tourist footfall and heritage preservation.",
      "eligibility": "City tourism boards and NGOs.",
      "application": "Submit proposal to Ministry of Tourism.",
      "documents": "Project documents.",
      "link": "https://tourism.gov.in/"
    },
    {
      "name": "International Cooperation Scheme",
      "details": "Provides financial assistance for tourism promotion abroad.",
      "benefits": "Support for participation in international fairs and exhibitions.",
      "eligibility": "Tourism stakeholders and organizations.",
      "application": "Apply through Ministry of Tourism.",
      "documents": "Proposal, company documents.",
      "link": "https://tourism.gov.in/"
    },
    {
      "name": "Tourist Visa on Arrival Scheme",
      "details": "Provides e-Visa facility for tourists from eligible countries.",
      "benefits": "Quick and easy visa approval.",
      "eligibility": "Foreign tourists from eligible countries.",
      "application": "Apply via official e-Visa portal.",
      "documents": "Passport, travel details.",
      "link": "https://indianvisaonline.gov.in/evisa/"
    },
    {
      "name": "Sustainable Tourism Criteria of India (STCI)",
      "details": "Encourages responsible and sustainable tourism practices.",
      "benefits": "Certification for eco-friendly tourism providers.",
      "eligibility": "Hotels, tour operators, and agencies.",
      "application": "Apply via IITTM.",
      "documents": "Business license, sustainability report.",
      "link": "https://iittm.ac.in/"
    },
    {
      "name": "Incredible India Tourist Police Initiative",
      "details": "Dedicated tourist police units for visitor safety.",
      "benefits": "Safety and assistance for tourists.",
      "eligibility": "State police departments.",
      "application": "Implemented at state level.",
      "documents": "NA.",
      "link": "https://tourism.gov.in/"
    },
    {
      "name": "Heritage Hotels Incentive Scheme",
      "details": "Encourages conversion of heritage buildings into hotels.",
      "benefits": "Tax incentives and marketing support.",
      "eligibility": "Heritage property owners.",
      "application": "Apply via state tourism departments.",
      "documents": "Property documents, project proposal.",
      "link": "https://tourism.gov.in/"
    },
    {
      "name": "National Strategy for Adventure Tourism",
      "details": "Promotes adventure tourism across India.",
      "benefits": "Training, safety guidelines, and promotion.",
      "eligibility": "Adventure operators and state boards.",
      "application": "Submit proposals to the Ministry of Tourism.",
      "documents": "Registration, safety certifications.",
      "link": "https://tourism.gov.in/"
    },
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
                        color: selectedTab == index ? Colors.white : Colors.black87,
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
                  icon: Icon(
                    Icons.star,
                    color: userRating >= starIndex ? Colors.amber : Colors.grey,
                  ),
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
