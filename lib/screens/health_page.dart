

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class HealthPage extends StatefulWidget {
  const HealthPage({super.key});

  @override
  State<HealthPage> createState() => _HealthPageState();
}

class _HealthPageState extends State<HealthPage> {
  final List<Map<String, String>> schemes = [
    {
      "name": "Ayushman Bharat",
      "details": "National Health Protection Scheme providing health coverage up to Rs.5 lakh per family per year.",
      "benefits": "Cashless hospitalization and treatment at empaneled hospitals.",
      "eligibility": "Rural and urban poor families based on SECC 2011 data.",
      "application": "Register at government health centers or online portal.",
      "documents": "Aadhaar, income certificate, ration card.",
      "link": "https://pmjay.gov.in/"
    },
    {
      "name": "National Health Mission",
      "details": "Strengthens public health infrastructure and services in India.",
      "benefits": "Maternal and child health services, vaccination, and health awareness.",
      "eligibility": "All citizens, especially rural and tribal populations.",
      "application": "Visit local health centers for services.",
      "documents": "None required for general services.",
      "link": "https://nhm.gov.in/"
    },
    {
      "name": "Janani Suraksha Yojana",
      "details": "Promotes institutional deliveries for safe motherhood.",
      "benefits": "Cash incentives for pregnant women delivering in health facilities.",
      "eligibility": "Pregnant women in rural and urban areas.",
      "application": "Register at local health center before delivery.",
      "documents": "Pregnancy registration card, ID proof.",
      "link": "https://nhm.gov.in/index1.php?lang=1&level=3&sublinkid=841&lid=309"
    },
    {
      "name": "Pradhan Mantri Swasthya Suraksha Yojana",
      "details": "Establishes AIIMS-like institutions in different states.",
      "benefits": "Access to high-quality tertiary healthcare services.",
      "eligibility": "All citizens of India.",
      "application": "Availing treatment at designated hospitals.",
      "documents": "Hospital registration documents.",
      "link": "https://main.mohfw.gov.in/pmssy"
    },
    {
      "name": "National AIDS Control Program",
      "details": "Prevents and controls the spread of HIV/AIDS in India.",
      "benefits": "Free HIV testing, counseling, and ART treatment.",
      "eligibility": "High-risk populations and general public.",
      "application": "Visit NACO centers for testing and treatment.",
      "documents": "ID proof, medical history if required.",
      "link": "https://naco.gov.in/"
    },
    {
      "name": "Pulse Polio Immunization",
      "details": "Immunization program to eradicate polio in India.",
      "benefits": "Free oral polio vaccine for children under 5.",
      "eligibility": "All children below 5 years of age.",
      "application": "Administered at health centers and vaccination camps.",
      "documents": "Child’s health card or birth certificate.",
      "link": "https://main.mohfw.gov.in/major-programmes/nhm/immunization/pulse-polio-programme"
    },
    {
      "name": "National Mental Health Program",
      "details": "Provides mental health services across the country.",
      "benefits": "Counseling, treatment, and rehabilitation support.",
      "eligibility": "All citizens with mental health needs.",
      "application": "Visit government hospitals or NIMHANS centers.",
      "documents": "Medical records, ID proof.",
      "link": "https://main.mohfw.gov.in/organisation/national-health-programmes/other-national-health-programmes/national-mental-health-programme"
    },
    {
      "name": "Reproductive and Child Health Program",
      "details": "Improves maternal and child health outcomes.",
      "benefits": "ANC, PNC, immunization, nutrition support.",
      "eligibility": "Pregnant women and children under 5.",
      "application": "Register at government health centers.",
      "documents": "Pregnancy card, child’s health card.",
      "link": "https://nhm.gov.in/index1.php?lang=1&level=2&sublinkid=821&lid=222"
    },
    {
      "name": "National Cancer Control Program",
      "details": "Provides screening and treatment for major cancers.",
      "benefits": "Early detection, treatment facilities, and awareness campaigns.",
      "eligibility": "Adults above 30 and high-risk groups.",
      "application": "Visit designated government hospitals.",
      "documents": "ID proof, medical records.",
      "link": "https://main.mohfw.gov.in/major-programmes/other-national-health-programmes/national-programme-prevention-and-control-cancer-diabetes"
    },
    {
      "name": "AYUSH Health Services",
      "details": "Promotes Ayurveda, Yoga, Unani, Siddha, and Homeopathy systems.",
      "benefits": "Free consultation and traditional treatments.",
      "eligibility": "All citizens.",
      "application": "Visit government AYUSH centers.",
      "documents": "ID proof.",
      "link": "https://main.ayush.gov.in/"
    },
    {
      "name": "National Programme for Health Care of Elderly",
      "details": "Focuses on healthcare of senior citizens.",
      "benefits": "Free check-ups, geriatric clinics, and health camps.",
      "eligibility": "Citizens above 60 years of age.",
      "application": "Register at government hospitals.",
      "documents": "Age proof, ID card.",
      "link": "https://main.mohfw.gov.in/major-programmes/nhm/national-programme-health-care-elderly-nphce"
    },
    {
      "name": "National Leprosy Eradication Program",
      "details": "Prevents, detects, and treats leprosy.",
      "benefits": "Free treatment and rehabilitation.",
      "eligibility": "All citizens with leprosy symptoms.",
      "application": "Register at designated centers or hospitals.",
      "documents": "Medical history, ID proof.",
      "link": "https://nlep.nic.in/"
    },
    {
      "name": "National Vector Borne Disease Control Program",
      "details": "Controls malaria, dengue, and other vector-borne diseases.",
      "benefits": "Free diagnosis, treatment, and awareness programs.",
      "eligibility": "All citizens in endemic areas.",
      "application": "Visit government health centers for treatment.",
      "documents": "None.",
      "link": "https://nvbdcp.gov.in/"
    },
    {
      "name": "Rashtriya Bal Swasthya Karyakram",
      "details": "Child health screening and early intervention services.",
      "benefits": "Screening, referral, and management for children.",
      "eligibility": "Children in schools and Anganwadis.",
      "application": "Register through schools or local health workers.",
      "documents": "School ID, birth certificate.",
      "link": "https://nhm.gov.in/index1.php?lang=1&level=3&sublinkid=1201&lid=360"
    },
    {
      "name": "Pradhan Mantri Jan Arogya Yojana",
      "details": "Health insurance scheme for secondary and tertiary care.",
      "benefits": "Cashless treatment at empaneled hospitals.",
      "eligibility": "Poor and vulnerable families.",
      "application": "Apply online or via CSC centers.",
      "documents": "Aadhaar, income certificate.",
      "link": "https://pmjay.gov.in/"
    },
    {
      "name": "National Oral Health Program",
      "details": "Promotes oral health awareness and treatment.",
      "benefits": "Free check-ups, dental treatments, and education.",
      "eligibility": "All citizens.",
      "application": "Visit government dental clinics.",
      "documents": "ID proof.",
      "link": "https://main.mohfw.gov.in/major-programmes/other-national-health-programmes/national-oral-health-programme"
    },
    {
      "name": "National Tobacco Control Program",
      "details": "Reduces tobacco consumption and related diseases.",
      "benefits": "Awareness campaigns, cessation support, and screening.",
      "eligibility": "All citizens.",
      "application": "Enroll in cessation programs at health centers.",
      "documents": "ID proof.",
      "link": "https://ntcp.nhp.gov.in/"
    },
    {
      "name": "Ayushman Bharat Health and Wellness Centres",
      "details": "Primary health care services for prevention and promotion.",
      "benefits": "Screening, maternal and child care, NCD management.",
      "eligibility": "All citizens.",
      "application": "Register at nearest HWCs.",
      "documents": "Aadhaar or ID proof.",
      "link": "https://ab-hwc.nhp.gov.in/"
    },
    {
      "name": "Pradhan Mantri Matru Vandana Yojana",
      "details": "Maternity benefit program providing cash incentives.",
      "benefits": "Cash assistance for pregnant women for first live birth.",
      "eligibility": "Pregnant women meeting scheme conditions.",
      "application": "Register at Anganwadi or health centers.",
      "documents": "Pregnancy card, ID proof.",
      "link": "https://pmmvy.nic.in/"
    },
    {
      "name": "National Programme for Prevention of Blindness",
      "details": "Prevents avoidable blindness and eye diseases.",
      "benefits": "Free eye screening and treatment.",
      "eligibility": "All citizens.",
      "application": "Visit government eye hospitals or camps.",
      "documents": "ID proof.",
      "link": "https://npcbvi.gov.in/"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Health Schemes", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return SchemeCard(scheme: scheme, color: Colors.teal);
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
