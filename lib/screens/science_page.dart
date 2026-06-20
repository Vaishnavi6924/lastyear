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



// import 'package:flutter/material.dart';
// import 'scheme_card.dart';

// class SciencePage extends StatefulWidget {
//   const SciencePage({super.key});

//   @override
//   State<SciencePage> createState() => _SciencePageState();
// }

// class _SciencePageState extends State<SciencePage> {
//   final List<Map<String, String>> schemes = [
//     {
//       "name": "ISRO Space Research Grants",
//       "details": "Supports research in space technology.",
//       "benefits": "Funding, mentorship, lab access.",
//       "eligibility": "Researchers and students.",
//       "application": "Apply via ISRO portal.",
//       "documents": "Research proposal, ID, project plan."
//     },
//     {
//       "name": "Department of Science & Technology Projects",
//       "details": "Funding for scientific research projects.",
//       "benefits": "Grants, scholarships, research support.",
//       "eligibility": "Researchers, institutions.",
//       "application": "Apply online on DST portal.",
//       "documents": "Research proposal, institutional endorsement."
//     },
//     // ... add 18 more schemes similarly
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Science & Innovation", style: TextStyle(fontWeight: FontWeight.bold)),
//         backgroundColor: Colors.amber,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: schemes.length,
//         itemBuilder: (context, index) {
//           final scheme = schemes[index];
//           return SchemeCard(scheme: scheme, color: Colors.amber);
//         },
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class SciencePage extends StatefulWidget {
  const SciencePage({super.key});

  @override
  State<SciencePage> createState() => _SciencePageState();
}

class _SciencePageState extends State<SciencePage> {
  final List<Map<String, String>> schemes = [
    {
      "name": "ISRO Space Research Grants",
      "details": "Supports research in space technology and satellite systems.",
      "benefits": "Funding, mentorship, and access to ISRO labs.",
      "eligibility": "Researchers, scientists, and post-graduate students.",
      "application": "Apply through ISRO Research Portal.",
      "documents": "Research proposal, Aadhaar, academic credentials.",
      "link": "https://www.isro.gov.in/"
    },
    {
      "name": "DST Science and Engineering Research Board (SERB)",
      "details": "Funds high-quality research in science and engineering.",
      "benefits": "Grants, fellowships, and research funding.",
      "eligibility": "Faculty members, scientists, and researchers.",
      "application": "Apply via SERB portal.",
      "documents": "Proposal, institution endorsement, Aadhaar.",
      "link": "https://www.serbonline.in/"
    },
    {
      "name": "INSPIRE Fellowship (DST)",
      "details": "Encourages talented students to pursue science careers.",
      "benefits": "Scholarships up to ₹80,000 annually.",
      "eligibility": "Students in natural and basic sciences.",
      "application": "Apply through INSPIRE official website.",
      "documents": "Marksheets, Aadhaar, ID proof.",
      "link": "https://online-inspire.gov.in/"
    },
    {
      "name": "CSIR Research Fellowship",
      "details": "Funds PhD and research in scientific fields.",
      "benefits": "Monthly fellowship and contingency grant.",
      "eligibility": "Postgraduates in science and engineering.",
      "application": "Apply via CSIR HRDG website.",
      "documents": "Research plan, Aadhaar, NOC from institution.",
      "link": "https://csirhrdg.res.in/"
    },
    {
      "name": "National Innovation Foundation (NIF) India",
      "details": "Promotes grassroots innovations and technologies.",
      "benefits": "Financial support, patent filing, and incubation.",
      "eligibility": "Innovators and students.",
      "application": "Submit innovation on NIF portal.",
      "documents": "Innovation description, ID proof.",
      "link": "https://nif.org.in/"
    },
    {
      "name": "AICTE MODROBS Scheme",
      "details": "Modernization and removal of obsolescence in labs.",
      "benefits": "Funding for lab equipment and upgrades.",
      "eligibility": "AICTE-approved institutions.",
      "application": "Apply via AICTE portal.",
      "documents": "Proposal, equipment details.",
      "link": "https://www.aicte-india.org/"
    },
    {
      "name": "Atal Innovation Mission (AIM)",
      "details": "Encourages innovation and entrepreneurship in schools and colleges.",
      "benefits": "Funding, mentorship, incubation centers.",
      "eligibility": "Schools, colleges, startups.",
      "application": "Apply on AIM official site.",
      "documents": "Proposal, registration proof.",
      "link": "https://aim.gov.in/"
    },
    {
      "name": "Biotechnology Ignition Grant (BIG)",
      "details": "Supports biotech startups and entrepreneurs.",
      "benefits": "Grant up to ₹50 lakh.",
      "eligibility": "Startups and individual innovators.",
      "application": "Apply via BIRAC portal.",
      "documents": "Business plan, Aadhaar, registration proof.",
      "link": "https://birac.nic.in/"
    },
    {
      "name": "TIDE 2.0 Scheme (MeitY)",
      "details": "Promotes tech startups in IoT, AI, and robotics.",
      "benefits": "Financial and technical support.",
      "eligibility": "Tech startups and entrepreneurs.",
      "application": "Apply through partner incubators.",
      "documents": "Startup registration, PAN, Aadhaar.",
      "link": "https://www.meity.gov.in/"
    },
    {
      "name": "Technology Development Board (TDB) Support",
      "details": "Funds commercialization of indigenous technologies.",
      "benefits": "Loans and equity support.",
      "eligibility": "Indian companies and R&D organizations.",
      "application": "Apply on TDB India website.",
      "documents": "Business plan, financials, project report.",
      "link": "https://tdb.gov.in/"
    },
    {
      "name": "Startup India Seed Fund",
      "details": "Supports startups in prototype development and trials.",
      "benefits": "Funding up to ₹20 lakh.",
      "eligibility": "Registered Indian startups.",
      "application": "Apply via Startup India portal.",
      "documents": "Startup certificate, Aadhaar, PAN.",
      "link": "https://www.startupindia.gov.in/"
    },
    {
      "name": "Innovation in Science Pursuit for Inspired Research (INSPIRE)",
      "details": "Encourages innovation among school and college students.",
      "benefits": "Scholarships and mentorship programs.",
      "eligibility": "Students of science streams.",
      "application": "Apply online via INSPIRE portal.",
      "documents": "Educational certificates, Aadhaar.",
      "link": "https://online-inspire.gov.in/"
    },
    {
      "name": "PRISM Scheme (DSIR)",
      "details": "Assists innovators to develop and commercialize inventions.",
      "benefits": "Funding up to ₹50 lakh for prototypes.",
      "eligibility": "Individuals and MSMEs.",
      "application": "Apply on DSIR PRISM website.",
      "documents": "Proposal, Aadhaar, business details.",
      "link": "https://dsir.gov.in/"
    },
    {
      "name": "ICMR Research Grants",
      "details": "Supports biomedical and health research.",
      "benefits": "Funding, collaboration with ICMR institutes.",
      "eligibility": "Medical researchers and institutions.",
      "application": "Apply via ICMR website.",
      "documents": "Research proposal, ethical approval.",
      "link": "https://main.icmr.nic.in/"
    },
    {
      "name": "Department of Biotechnology (DBT) Fellowship",
      "details": "Funds biotech research and innovation.",
      "benefits": "Monthly stipend and project grant.",
      "eligibility": "PhD scholars and postdocs.",
      "application": "Apply through DBT website.",
      "documents": "CV, proposal, ID proof.",
      "link": "https://dbtindia.gov.in/"
    },
    {
      "name": "NITI Aayog Atal Research Centres",
      "details": "Promotes multidisciplinary research collaborations.",
      "benefits": "Government funding and infrastructure.",
      "eligibility": "Recognized institutions and R&D centers.",
      "application": "Apply via NITI Aayog portal.",
      "documents": "Proposal, institution details.",
      "link": "https://www.niti.gov.in/"
    },
    {
      "name": "AI Research Fellowship (MeitY)",
      "details": "Funds artificial intelligence research projects.",
      "benefits": "Monthly fellowship and project grant.",
      "eligibility": "Researchers and PhD students.",
      "application": "Apply via MeitY portal.",
      "documents": "Proposal, Aadhaar, qualification proof.",
      "link": "https://www.meity.gov.in/"
    },
    {
      "name": "Young Scientist Programme (YUVIKA) - ISRO",
      "details": "Motivates young students to pursue space science.",
      "benefits": "ISRO training, workshops, and mentorship.",
      "eligibility": "School students of Class 9-10.",
      "application": "Apply on ISRO YUVIKA portal.",
      "documents": "Student ID, Aadhaar, school certificate.",
      "link": "https://www.isro.gov.in/"
    },
    {
      "name": "Women Scientist Scheme (KIRAN)",
      "details": "Encourages women scientists to return to research.",
      "benefits": "Funding and fellowship up to ₹55,000/month.",
      "eligibility": "Women with science background.",
      "application": "Apply through DST KIRAN portal.",
      "documents": "CV, proposal, Aadhaar.",
      "link": "https://dst.gov.in/"
    },
    {
      "name": "NITI AIM ARISE Challenge",
      "details": "Supports innovation in MSMEs through challenges.",
      "benefits": "Funding and mentorship.",
      "eligibility": "Registered startups and MSMEs.",
      "application": "Apply via AIM/NITI Aayog website.",
      "documents": "Startup certificate, Aadhaar, proposal.",
      "link": "https://aim.gov.in/"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Science & Innovation",
            style: TextStyle(fontWeight: FontWeight.bold)),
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
