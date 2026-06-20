



// import 'package:flutter/material.dart';
// import 'scheme_card.dart';

// class SportsPage extends StatefulWidget {
//   const SportsPage({super.key});

//   @override
//   State<SportsPage> createState() => _SportsPageState();
// }

// class _SportsPageState extends State<SportsPage> {
//   final List<Map<String, String>> schemes = [
//     {
//       "name": "Khelo India",
//       "details": "National programme for talent identification.",
//       "benefits": "Financial support, scholarships.",
//       "eligibility": "Young athletes aged 10–18.",
//       "application": "Apply via Khelo India portal.",
//       "documents": "Birth certificate, sports records."
//     },
//     {
//       "name": "Rajiv Gandhi Khel Abhiyan",
//       "details": "Promotes sports in rural areas.",
//       "benefits": "Training facilities, coaching.",
//       "eligibility": "Rural students interested in sports.",
//       "application": "Through local sports authorities.",
//       "documents": "Aadhaar, school certificate."
//     },
//     {
//       "name": "National Sports Talent Contest",
//       "details": "Identifies sports talent at school level.",
//       "benefits": "Scholarships and training.",
//       "eligibility": "School children.",
//       "application": "Apply via school authorities.",
//       "documents": "School ID, Aadhaar."
//     },
//     // ... add 17 more schemes similarly
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Sports & Culture", style: TextStyle(fontWeight: FontWeight.bold)),
//         backgroundColor: Colors.redAccent,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: schemes.length,
//         itemBuilder: (context, index) {
//           final scheme = schemes[index];
//           return SchemeCard(scheme: scheme, color: Colors.redAccent);
//         },
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class SportsPage extends StatefulWidget {
  const SportsPage({super.key});

  @override
  State<SportsPage> createState() => _SportsPageState();
}

class _SportsPageState extends State<SportsPage> {
  final List<Map<String, String>> schemes = [
    {
      "name": "Khelo India",
      "details": "National programme for talent identification and sports development.",
      "benefits": "Financial support, training, and scholarships.",
      "eligibility": "Young athletes aged 10–18.",
      "application": "Apply via the Khelo India official portal.",
      "documents": "Birth certificate, Aadhaar, sports certificates.",
      "link": "https://kheloindia.gov.in/"
    },
    {
      "name": "Rajiv Gandhi Khel Abhiyan",
      "details": "Promotes sports and infrastructure in rural areas.",
      "benefits": "Coaching, sports equipment, and playgrounds.",
      "eligibility": "Rural youth and schools.",
      "application": "Apply through local sports authorities.",
      "documents": "Aadhaar, school certificate.",
      "link": "https://yas.nic.in/"
    },
    {
      "name": "National Sports Talent Contest (NSTC)",
      "details": "Identifies talented students at the school level.",
      "benefits": "Training and scholarships.",
      "eligibility": "School students aged 8–14.",
      "application": "Apply online through the SAI portal.",
      "documents": "Birth certificate, school ID.",
      "link": "https://sportsauthorityofindia.nic.in/"
    },
    {
      "name": "Fit India Movement",
      "details": "Encourages physical fitness and awareness.",
      "benefits": "Fitness programs, awards, and participation badges.",
      "eligibility": "All citizens of India.",
      "application": "Register for Fit India events online.",
      "documents": "None required.",
      "link": "https://fitindia.gov.in/"
    },
    {
      "name": "Sports Quota Scholarships",
      "details": "Scholarships for students excelling in sports.",
      "benefits": "Admission under sports quota, fee concessions.",
      "eligibility": "Students with recognized sports achievements.",
      "application": "Apply through educational institutions.",
      "documents": "Sports certificate, ID proof.",
      "link": "https://yas.nic.in/"
    },
    {
      "name": "National Sports Development Fund",
      "details": "Supports elite athletes and sports organizations.",
      "benefits": "Financial aid, equipment, and training.",
      "eligibility": "National and international athletes.",
      "application": "Apply via the Youth Affairs & Sports portal.",
      "documents": "Performance records, ID proof.",
      "link": "https://yas.nic.in/"
    },
    {
      "name": "Pandit Deendayal Upadhyay National Welfare Fund for Sportspersons",
      "details": "Financial assistance for sportspersons in distress.",
      "benefits": "Monetary and medical help.",
      "eligibility": "Sportspersons facing financial hardship.",
      "application": "Submit form on official sports welfare site.",
      "documents": "Medical proof, ID, certificates.",
      "link": "https://yas.nic.in/sports/"
    },
    {
      "name": "Talent Search and Training Scheme (TSTS)",
      "details": "Promotes sports talent through training camps.",
      "benefits": "Free coaching, accommodation, and kits.",
      "eligibility": "Young athletes identified by SAI.",
      "application": "Apply through SAI regional centers.",
      "documents": "Birth certificate, Aadhaar.",
      "link": "https://sportsauthorityofindia.nic.in/"
    },
    {
      "name": "Pension to Meritorious Sportspersons",
      "details": "Monthly pension for retired sportspersons.",
      "benefits": "Financial security post-retirement.",
      "eligibility": "Sportspersons with national medals.",
      "application": "Apply through Ministry of Sports portal.",
      "documents": "Achievement proof, ID.",
      "link": "https://yas.nic.in/"
    },
    {
      "name": "Sports Authority of India (SAI) Training Centers",
      "details": "World-class training for young athletes.",
      "benefits": "Coaching, accommodation, and nutrition.",
      "eligibility": "Athletes selected via trials.",
      "application": "Apply online on the SAI portal.",
      "documents": "Aadhaar, sports certificates.",
      "link": "https://sportsauthorityofindia.nic.in/"
    },
    {
      "name": "National Adventure Award",
      "details": "Recognizes excellence in adventure activities.",
      "benefits": "Award recognition and cash prize.",
      "eligibility": "Citizens excelling in adventure sports.",
      "application": "Apply online at the YAS portal.",
      "documents": "Achievement proof, ID.",
      "link": "https://yas.nic.in/"
    },
    {
      "name": "Rashtriya Khel Protsahan Puruskar",
      "details": "Award for organizations promoting sports.",
      "benefits": "National recognition and honor.",
      "eligibility": "Private/public organizations.",
      "application": "Submit applications on official site.",
      "documents": "Proof of contribution, ID.",
      "link": "https://yas.nic.in/"
    },
    {
      "name": "National Sports Awards",
      "details": "Recognizes outstanding sportspersons yearly.",
      "benefits": "Medals, cash prizes, recognition.",
      "eligibility": "National/international medalists.",
      "application": "Apply via national sports federations.",
      "documents": "Performance records.",
      "link": "https://yas.nic.in/"
    },
    {
      "name": "Promotion of Rural Sports Scheme",
      "details": "Develops sports in rural and tribal regions.",
      "benefits": "Funding and infrastructure support.",
      "eligibility": "Rural youth and panchayats.",
      "application": "Apply through local sports departments.",
      "documents": "Aadhaar, residence proof.",
      "link": "https://yas.nic.in/"
    },
    {
      "name": "Women in Sports Empowerment Scheme",
      "details": "Encourages women's participation in sports.",
      "benefits": "Training, financial support, scholarships.",
      "eligibility": "Women athletes of India.",
      "application": "Apply through official YAS website.",
      "documents": "ID proof, sports certificate.",
      "link": "https://yas.nic.in/"
    },
    {
      "name": "Mission Olympic 2024",
      "details": "Prepares athletes for the Olympic Games.",
      "benefits": "Coaching, funding, and world-class facilities.",
      "eligibility": "Elite athletes selected by federations.",
      "application": "Apply via SAI selection programs.",
      "documents": "Performance certificate, ID.",
      "link": "https://sportsauthorityofindia.nic.in/"
    },
    {
      "name": "National Physical Fitness Program",
      "details": "Promotes fitness among school students.",
      "benefits": "Fitness kits, awareness sessions.",
      "eligibility": "Students of recognized schools.",
      "application": "Enroll via school authorities.",
      "documents": "School ID, Aadhaar.",
      "link": "https://fitindia.gov.in/"
    },
    {
      "name": "Sports Infrastructure Development Scheme",
      "details": "Builds sports complexes and stadiums.",
      "benefits": "Infrastructure grants to states.",
      "eligibility": "State/local governments.",
      "application": "Proposal submission online.",
      "documents": "Project proposal, ID.",
      "link": "https://yas.nic.in/"
    },
    {
      "name": "Paralympic Sports Development Program",
      "details": "Supports para-athletes across India.",
      "benefits": "Training, equipment, and coaching.",
      "eligibility": "Differently-abled athletes.",
      "application": "Apply through Paralympic Committee of India.",
      "documents": "Disability certificate, ID.",
      "link": "https://paralympicindia.org.in/"
    },
    {
      "name": "University Sports Development Scheme",
      "details": "Encourages sports at university level.",
      "benefits": "Funding, tournaments, and scholarships.",
      "eligibility": "College and university students.",
      "application": "Apply via university sports departments.",
      "documents": "College ID, Aadhaar.",
      "link": "https://yas.nic.in/"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sports & Culture", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.redAccent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return SchemeCard(scheme: scheme, color: Colors.redAccent);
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







