


// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:my_schemes_copy1/screens/education_page.dart' hide SchemeCard;
// import 'scheme_card.dart'; // Reuse SchemeCard widget

// class BusinessPage extends StatefulWidget {
//   const BusinessPage({super.key});

//   @override
//   State<BusinessPage> createState() => _BusinessPageState();
// }

// class _BusinessPageState extends State<BusinessPage> {
//   final List<Map<String, String>> schemes = [
//     {
//       "name": "Startup India",
//       "details": "Promotes entrepreneurship by providing tax exemptions and funding support.",
//       "benefits": "Funding, mentorship, tax breaks, regulatory support.",
//       "eligibility": "Innovative startups registered in India.",
//       "application": "Register via Startup India portal.",
//       "documents": "Incorporation certificate, PAN, project proposal.",
//       "applyLink": "https://www.startupindia.gov.in/"
//     },
//     {
//       "name": "Stand Up India",
//       "details": "Facilitates bank loans to women and SC/ST entrepreneurs.",
//       "benefits": "Collateral-free loans between Rs. 10 lakhs and Rs. 1 crore.",
//       "eligibility": "SC/ST or women entrepreneurs.",
//       "application": "Apply at banks through Stand Up India portal.",
//       "documents": "Aadhaar, business plan, PAN, bank account.",
//       "applyLink": "https://www.standupmitra.in/"
//     },
//     {
//       "name": "MSME Scheme",
//       "details": "Supports Micro, Small & Medium Enterprises with loans and incentives.",
//       "benefits": "Financial assistance, subsidies, marketing support.",
//       "eligibility": "Registered MSME businesses in India.",
//       "application": "Apply online through MSME Ministry portal.",
//       "documents": "Udyog Aadhaar registration, PAN, bank account.",
//       "applyLink": "https://msme.gov.in/"
//     },
//     {
//       "name": "Atal Innovation Mission",
//       "details": "Promotes entrepreneurship and innovation among youth and startups.",
//       "benefits": "Incubation, funding, mentorship, innovation hubs.",
//       "eligibility": "Startups, schools, and entrepreneurs.",
//       "application": "Register through AIM portal.",
//       "documents": "Project proposal, Aadhaar, business details.",
//       "applyLink": "https://aim.gov.in/"
//     },
//     {
//       "name": "Credit Guarantee Fund Scheme (CGTMSE)",
//       "details": "Provides credit guarantees to collateral-free loans to MSMEs.",
//       "benefits": "Easier access to bank loans.",
//       "eligibility": "MSMEs with collateral-free loans.",
//       "application": "Apply via banks offering CGTMSE loans.",
//       "documents": "Udyog Aadhaar, bank documents.",
//       "applyLink": "https://www.cgtmse.in/"
//     },
//     {
//       "name": "National Small Industries Corporation (NSIC) Scheme",
//       "details": "Supports MSMEs through credit, marketing, and technology support.",
//       "benefits": "Loans, supply chain support, export assistance.",
//       "eligibility": "Small businesses registered with NSIC.",
//       "application": "Apply via NSIC online portal.",
//       "documents": "Registration certificate, PAN, project plan.",
//       "applyLink": "https://www.nsic.co.in/"
//     },
//     {
//       "name": "TREAD Scheme (Trade Related Entrepreneurship Assistance and Development)",
//       "details": "Promotes entrepreneurship among marginalized groups.",
//       "benefits": "Financial assistance, training, and advisory services.",
//       "eligibility": "Women, SC/ST entrepreneurs.",
//       "application": "Apply via TREAD portal.",
//       "documents": "Aadhaar, business plan, bank account.",
//       "applyLink": "https://msme.gov.in/schemes/trade-related-entrepreneurship-assistance-and-development-tread-scheme"
//     },
//     {
//       "name": "Credit Linked Capital Subsidy for Technology Upgradation (CLCSS)",
//       "details": "Provides capital subsidy for technology upgradation of MSMEs.",
//       "benefits": "15% capital subsidy on technology purchase.",
//       "eligibility": "MSMEs planning technology upgrade.",
//       "application": "Apply via banks or project approval agency.",
//       "documents": "Project report, bank documents, PAN.",
//       "applyLink": "https://clcss.dcmsme.gov.in/"
//     },
//     {
//       "name": "Market Development Assistance Scheme (MDA)",
//       "details": "Assists MSMEs in marketing and exports.",
//       "benefits": "Financial support for trade fairs, exhibitions, and marketing.",
//       "eligibility": "Registered MSMEs with export potential.",
//       "application": "Apply through MSME Ministry.",
//       "documents": "Udyog Aadhaar, export documents.",
//       "applyLink": "https://msme.gov.in/"
//     },
//     {
//       "name": "Cluster Development Programme (MSE-CDP)",
//       "details": "Supports MSMEs in clusters to improve productivity and competitiveness.",
//       "benefits": "Financial aid, technology, training, marketing support.",
//       "eligibility": "MSME units in identified clusters.",
//       "application": "Apply via Ministry of MSME or state offices.",
//       "documents": "Cluster registration, Udyog Aadhaar.",
//       "applyLink": "https://cluster.dcmsme.gov.in/"
//     },
//     {
//       "name": "Venture Capital Assistance Scheme (SFAC)",
//       "details": "Promotes venture funding for startups and SMEs.",
//       "benefits": "Equity funding and mentoring.",
//       "eligibility": "Registered startups and SMEs.",
//       "application": "Apply through VC funds approved by Government.",
//       "documents": "Business plan, incorporation certificate.",
//       "applyLink": "https://sfacindia.com/"
//     },
//     {
//       "name": "Technology Upgradation Fund Scheme (TUFS)",
//       "details": "Promotes modernization of MSMEs with updated technology.",
//       "benefits": "Subsidy for purchasing new machinery and technology.",
//       "eligibility": "MSME registered units.",
//       "application": "Apply through banks or nodal agencies.",
//       "documents": "Project report, PAN, bank account.",
//       "applyLink": "https://texmin.nic.in/schemes/tuft"
//     },
//     {
//       "name": "Export Promotion Capital Goods Scheme (EPCG)",
//       "details": "Encourages exporters to upgrade technology and increase exports.",
//       "benefits": "Duty-free import of capital goods.",
//       "eligibility": "Exporting companies.",
//       "application": "Apply via DGFT portal.",
//       "documents": "IEC code, PAN, project details.",
//       "applyLink": "https://dgft.gov.in/"
//     },
//     {
//       "name": "National Entrepreneurship Awards (NEA)",
//       "details": "Recognizes outstanding entrepreneurs in India.",
//       "benefits": "Recognition, mentoring, and awards.",
//       "eligibility": "Entrepreneurs across sectors.",
//       "application": "Apply online at NEA portal.",
//       "documents": "Business registration, PAN.",
//       "applyLink": "https://www.msde.gov.in/"
//     },
//     {
//       "name": "Pradhan Mantri Mudra Yojana (PMMY)",
//       "details": "Provides loans to non-corporate, non-farm small businesses.",
//       "benefits": "Loan up to Rs. 10 lakh without collateral.",
//       "eligibility": "Small business owners.",
//       "application": "Apply through banks or MUDRA portal.",
//       "documents": "Aadhaar, business plan, bank account.",
//       "applyLink": "https://www.mudra.org.in/"
//     },
//     {
//       "name": "STEP Scheme (Support to Training and Employment Programme for Women)",
//       "details": "Promotes self-employment and skill development for women.",
//       "benefits": "Training, financial support, and employment assistance.",
//       "eligibility": "Women aged 18 and above.",
//       "application": "Apply through local implementing agencies.",
//       "documents": "Aadhaar, educational certificates.",
//       "applyLink": "https://wcd.nic.in/schemes/support-training-and-employment-programme-women-step"
//     },
//     {
//       "name": "NSCFDC Scheme",
//       "details": "Provides financial assistance to SC entrepreneurs.",
//       "benefits": "Loans, grants, and subsidy support.",
//       "eligibility": "SC entrepreneurs with viable projects.",
//       "application": "Apply via NSCFDC portal.",
//       "documents": "Caste certificate, project report, PAN.",
//       "applyLink": "https://nscfdc.nic.in/"
//     },
//     {
//       "name": "NBCFDC Scheme",
//       "details": "Supports entrepreneurship among OBCs.",
//       "benefits": "Financial aid, loans, and capacity building.",
//       "eligibility": "OBC entrepreneurs.",
//       "application": "Apply via NBCFDC portal.",
//       "documents": "Caste certificate, project plan.",
//       "applyLink": "https://nbcfdc.gov.in/"
//     },
//     {
//       "name": "CGTMSE Scheme",
//       "details": "Provides guarantee for collateral-free loans to MSMEs.",
//       "benefits": "Improved loan access.",
//       "eligibility": "MSMEs availing bank loans.",
//       "application": "Apply through CGTMSE registered banks.",
//       "documents": "Udyog Aadhaar, bank documents.",
//       "applyLink": "https://www.cgtmse.in/"
//     },
//     {
//       "name": "Cluster Development Fund",
//       "details": "Supports MSME clusters with common infrastructure.",
//       "benefits": "Funding for shared facilities and technology upgrades.",
//       "eligibility": "MSME units in clusters.",
//       "application": "Apply through Ministry of MSME/state offices.",
//       "documents": "Cluster registration, project plan.",
//       "applyLink": "https://cluster.dcmsme.gov.in/"
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Business & Entrepreneurship",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.orange,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: schemes.length,
//         itemBuilder: (context, index) {
//           final scheme = schemes[index];
//           return SchemeCard(scheme: scheme, color: Colors.orange);
//         },
//       ),
//     );
//   }
// }






import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class BusinessPage extends StatefulWidget {
  const BusinessPage({super.key});

  @override
  State<BusinessPage> createState() => _BusinessPageState();
}

class _BusinessPageState extends State<BusinessPage> {
  final List<Map<String, String>> schemes = [
    {
      "name": "Startup India",
      "details": "Promotes entrepreneurship by providing tax exemptions and funding support.",
      "benefits": "Funding, mentorship, tax breaks, regulatory support.",
      "eligibility": "Innovative startups registered in India.",
      "application": "Register via Startup India portal.",
      "documents": "Incorporation certificate, PAN, project proposal.",
      "link": "https://www.startupindia.gov.in/"
    },
    {
      "name": "Stand Up India",
      "details": "Facilitates bank loans to women and SC/ST entrepreneurs.",
      "benefits": "Collateral-free loans between Rs. 10 lakhs and Rs. 1 crore.",
      "eligibility": "SC/ST or women entrepreneurs.",
      "application": "Apply at banks through Stand Up India portal.",
      "documents": "Aadhaar, business plan, PAN, bank account.",
      "link": "https://www.standupmitra.in/"
    },
    {
      "name": "MSME Scheme",
      "details": "Supports Micro, Small & Medium Enterprises with loans and incentives.",
      "benefits": "Financial assistance, subsidies, marketing support.",
      "eligibility": "Registered MSME businesses in India.",
      "application": "Apply online through MSME Ministry portal.",
      "documents": "Udyog Aadhaar registration, PAN, bank account.",
      "link": "https://msme.gov.in/"
    },
    {
      "name": "Atal Innovation Mission",
      "details": "Promotes entrepreneurship and innovation among youth and startups.",
      "benefits": "Incubation, funding, mentorship, innovation hubs.",
      "eligibility": "Startups, schools, and entrepreneurs.",
      "application": "Register through AIM portal.",
      "documents": "Project proposal, Aadhaar, business details.",
      "link": "https://aim.gov.in/"
    },
    {
      "name": "Credit Guarantee Fund Scheme (CGTMSE)",
      "details": "Provides credit guarantees to collateral-free loans to MSMEs.",
      "benefits": "Easier access to bank loans.",
      "eligibility": "MSMEs with collateral-free loans.",
      "application": "Apply via banks offering CGTMSE loans.",
      "documents": "Udyog Aadhaar, bank documents.",
      "link": "https://www.cgtmse.in/"
    },
    {
      "name": "National Small Industries Corporation (NSIC)",
      "details": "Supports MSMEs through credit, marketing, and technology support.",
      "benefits": "Loans, supply chain support, export assistance.",
      "eligibility": "Small businesses registered with NSIC.",
      "application": "Apply via NSIC online portal.",
      "documents": "Registration certificate, PAN, project plan.",
      "link": "https://www.nsic.co.in/"
    },
    {
      "name": "TREAD Scheme",
      "details": "Promotes entrepreneurship among marginalized groups.",
      "benefits": "Financial assistance, training, and advisory services.",
      "eligibility": "Women, SC/ST entrepreneurs.",
      "application": "Apply via TREAD portal.",
      "documents": "Aadhaar, business plan, bank account.",
      "link": "https://msme.gov.in/schemes/trade-related-entrepreneurship-assistance-and-development-tread-scheme"
    },
    {
      "name": "CLCSS Scheme",
      "details": "Provides capital subsidy for technology upgradation of MSMEs.",
      "benefits": "15% capital subsidy on technology purchase.",
      "eligibility": "MSMEs planning technology upgrade.",
      "application": "Apply via banks or project approval agency.",
      "documents": "Project report, bank documents, PAN.",
      "link": "https://clcss.dcmsme.gov.in/"
    },
    {
      "name": "Market Development Assistance (MDA)",
      "details": "Assists MSMEs in marketing and exports.",
      "benefits": "Financial support for trade fairs, exhibitions, and marketing.",
      "eligibility": "Registered MSMEs with export potential.",
      "application": "Apply through MSME Ministry.",
      "documents": "Udyog Aadhaar, export documents.",
      "link": "https://msme.gov.in/"
    },
    {
      "name": "Cluster Development Programme (MSE-CDP)",
      "details": "Supports MSMEs in clusters to improve productivity and competitiveness.",
      "benefits": "Financial aid, technology, training, marketing support.",
      "eligibility": "MSME units in identified clusters.",
      "application": "Apply via Ministry of MSME or state offices.",
      "documents": "Cluster registration, Udyog Aadhaar.",
      "link": "https://cluster.dcmsme.gov.in/"
    },
    {
      "name": "Venture Capital Assistance (SFAC)",
      "details": "Promotes venture funding for startups and SMEs.",
      "benefits": "Equity funding and mentoring.",
      "eligibility": "Registered startups and SMEs.",
      "application": "Apply through VC funds approved by Government.",
      "documents": "Business plan, incorporation certificate.",
      "link": "https://sfacindia.com/"
    },
    {
      "name": "Technology Upgradation Fund (TUFS)",
      "details": "Promotes modernization of MSMEs with updated technology.",
      "benefits": "Subsidy for purchasing new machinery and technology.",
      "eligibility": "MSME registered units.",
      "application": "Apply through banks or nodal agencies.",
      "documents": "Project report, PAN, bank account.",
      "link": "https://texmin.nic.in/schemes/tuft"
    },
    {
      "name": "EPCG Scheme",
      "details": "Encourages exporters to upgrade technology and increase exports.",
      "benefits": "Duty-free import of capital goods.",
      "eligibility": "Exporting companies.",
      "application": "Apply via DGFT portal.",
      "documents": "IEC code, PAN, project details.",
      "link": "https://dgft.gov.in/"
    },
    {
      "name": "National Entrepreneurship Awards (NEA)",
      "details": "Recognizes outstanding entrepreneurs in India.",
      "benefits": "Recognition, mentoring, and awards.",
      "eligibility": "Entrepreneurs across sectors.",
      "application": "Apply online at NEA portal.",
      "documents": "Business registration, PAN.",
      "link": "https://www.msde.gov.in/"
    },
    {
      "name": "Mudra Yojana (PMMY)",
      "details": "Provides loans to non-corporate, non-farm small businesses.",
      "benefits": "Loan up to Rs. 10 lakh without collateral.",
      "eligibility": "Small business owners.",
      "application": "Apply through banks or MUDRA portal.",
      "documents": "Aadhaar, business plan, bank account.",
      "link": "https://www.mudra.org.in/"
    },
    {
      "name": "STEP Scheme",
      "details": "Promotes self-employment and skill development for women.",
      "benefits": "Training, financial support, and employment assistance.",
      "eligibility": "Women aged 18 and above.",
      "application": "Apply through local implementing agencies.",
      "documents": "Aadhaar, educational certificates.",
      "link": "https://wcd.nic.in/schemes/support-training-and-employment-programme-women-step"
    },
    {
      "name": "NSCFDC Scheme",
      "details": "Provides financial assistance to SC entrepreneurs.",
      "benefits": "Loans, grants, and subsidy support.",
      "eligibility": "SC entrepreneurs with viable projects.",
      "application": "Apply via NSCFDC portal.",
      "documents": "Caste certificate, project report, PAN.",
      "link": "https://nscfdc.nic.in/"
    },
    {
      "name": "NBCFDC Scheme",
      "details": "Supports entrepreneurship among OBCs.",
      "benefits": "Financial aid, loans, and capacity building.",
      "eligibility": "OBC entrepreneurs.",
      "application": "Apply via NBCFDC portal.",
      "documents": "Caste certificate, project plan.",
      "link": "https://nbcfdc.gov.in/"
    },
    {
      "name": "CGTMSE Scheme",
      "details": "Provides guarantee for collateral-free loans to MSMEs.",
      "benefits": "Improved loan access.",
      "eligibility": "MSMEs availing bank loans.",
      "application": "Apply through CGTMSE registered banks.",
      "documents": "Udyog Aadhaar, bank documents.",
      "link": "https://www.cgtmse.in/"
    },
    {
      "name": "Cluster Development Fund",
      "details": "Supports MSME clusters with common infrastructure.",
      "benefits": "Funding for shared facilities and technology upgrades.",
      "eligibility": "MSME units in clusters.",
      "application": "Apply through Ministry of MSME/state offices.",
      "documents": "Cluster registration, project plan.",
      "link": "https://cluster.dcmsme.gov.in/"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Business & Entrepreneurship", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.orange,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return SchemeCard(scheme: scheme, color: Colors.orange);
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
            Text(widget.scheme["name"]!, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: widget.color)),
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
                      labelStyle: TextStyle(color: selectedTab == index ? Colors.white : Colors.black87),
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
              style: ElevatedButton.styleFrom(backgroundColor: widget.color, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
              icon: const Icon(Icons.open_in_new, color: Colors.white),
              label: const Text("Apply Now", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 12),
            Row(
              children: List.generate(5, (i) {
                final starIndex = i + 1;
                return IconButton(
                  onPressed: () => setState(() => userRating = starIndex.toDouble()),
                  icon: Icon(Icons.star, color: userRating >= starIndex ? Colors.amber : Colors.grey),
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
          CircleAvatar(backgroundColor: color.withOpacity(0.1), child: Icon(icon, color: color)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
