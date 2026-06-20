// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:url_launcher/url_launcher.dart'; // ✅ Added

// class AgriculturePage extends StatefulWidget {
//   const AgriculturePage({super.key});

//   @override
//   State<AgriculturePage> createState() => _AgriculturePageState();
// }

// class _AgriculturePageState extends State<AgriculturePage> {
//   final List<Map<String, String>> schemes = [
//     {
//       "name": "PM-Kisan Samman Nidhi",
//       "details":
//           "Income support scheme providing Rs. 6000 per year to small farmers.",
//       "benefits": "Direct cash transfer to farmer families.",
//       "eligibility": "Small and marginal farmers with cultivable land.",
//       "application":
//           "Register online via PM-Kisan portal or local authorities.",
//       "documents": "Aadhaar, land records, bank account details.",
//       "applyLink": "https://pmkisan.gov.in/",
//     },
//     {
//       "name": "Soil Health Card Scheme",
//       "details":
//           "Provides soil health cards to farmers for better crop planning.",
//       "benefits": "Improved crop productivity and soil management.",
//       "eligibility": "All farmers in India.",
//       "application": "Apply through local agriculture offices.",
//       "documents": "Land documents, Aadhaar card.",
//       "applyLink": "https://soilhealth.dac.gov.in/",
//     },
//     {
//       "name": "National Agriculture Market (e-NAM)",
//       "details": "Digital platform for farmers to sell produce nationwide.",
//       "benefits": "Better price discovery and market access.",
//       "eligibility": "Registered farmers and traders.",
//       "application": "Register on e-NAM portal or at mandis.",
//       "documents": "Farmer ID, Aadhaar, bank account.",
//       "applyLink": "https://enam.gov.in/web/",
//     },
//     {
//       "name": "Pradhan Mantri Fasal Bima Yojana",
//       "details": "Crop insurance scheme for protection against crop loss.",
//       "benefits": "Insurance cover for natural calamities, pests, diseases.",
//       "eligibility": "All farmers growing notified crops.",
//       "application": "Apply via insurance companies or bank during sowing.",
//       "documents": "Kisan card, Aadhaar, crop details.",
//       "applyLink": "https://pmfby.gov.in/",
//     },
//     {
//       "name": "Rashtriya Krishi Vikas Yojana",
//       "details": "Boosts agricultural growth and infrastructure.",
//       "benefits": "Financial assistance for irrigation, seeds, and technology.",
//       "eligibility": "State governments implement for farmers.",
//       "application": "Through state agriculture departments.",
//       "documents": "Application as per state guidelines.",
//       "applyLink": "https://rkvy.nic.in/",
//     },
//     {
//       "name": "National Mission on Sustainable Agriculture",
//       "details":
//           "Promotes sustainable agriculture practices and climate-resilient farming.",
//       "benefits": "Technical support, subsidies, and training.",
//       "eligibility": "All farmers in India.",
//       "application": "Contact local agriculture extension centers.",
//       "documents": "Farmer ID, land records.",
//       "applyLink": "https://nmsa.dac.gov.in/",
//     },
//     {
//       "name": "Pradhan Mantri Krishi Sinchai Yojana",
//       "details":
//           "Irrigation scheme to expand cultivable area under assured irrigation.",
//       "benefits": "Water efficiency, increased productivity.",
//       "eligibility": "All farmers in India.",
//       "application": "Register at local agriculture offices.",
//       "documents": "Land documents, Aadhaar.",
//       "applyLink": "https://pmksy.gov.in/",
//     },
//     {
//       "name": "Kisan Credit Card",
//       "details": "Provides short-term credit to farmers for crop production.",
//       "benefits": "Affordable loans for seeds, fertilizers, and equipment.",
//       "eligibility": "Small and marginal farmers.",
//       "application": "Apply at banks or cooperative societies.",
//       "documents": "Aadhaar, land records, bank passbook.",
//       "applyLink": "https://pmmodiyojanaye.in/kisan-credit-card-online-apply/",
//     },
//     {
//       "name": "Sub-Mission on Agroforestry",
//       "details":
//           "Encourages farmers to grow trees on farmland for income and sustainability.",
//       "benefits": "Financial incentives and technical guidance.",
//       "eligibility": "Land-owning farmers.",
//       "application": "Apply through state agriculture departments.",
//       "documents": "Land records, Aadhaar.",
//       "applyLink": "https://agricoop.nic.in/en/Mission-SMAF",
//     },
//     {
//       "name": "Mission for Integrated Development of Horticulture",
//       "details": "Supports horticulture crops for income diversification.",
//       "benefits": "Subsidies for cultivation, post-harvest management.",
//       "eligibility": "Farmers growing horticulture crops.",
//       "application": "Register via state horticulture offices.",
//       "documents": "Land and crop records.",
//       "applyLink": "https://midh.gov.in/",
//     },
//     {
//       "name": "National Food Security Mission",
//       "details":
//           "Increases production of rice, wheat, pulses, and coarse cereals.",
//       "benefits": "Financial support and technology for higher yield.",
//       "eligibility": "Farmers cultivating target crops.",
//       "application": "Apply through agriculture offices.",
//       "documents": "Farmer ID, land records.",
//       "applyLink": "https://nfsm.gov.in/",
//     },
//     {
//       "name": "Paramparagat Krishi Vikas Yojana",
//       "details": "Promotes organic farming in clusters.",
//       "benefits": "Technical support and certification for organic produce.",
//       "eligibility": "Interested farmers in clusters.",
//       "application": "Apply via state agriculture departments.",
//       "documents": "Land ownership documents.",
//       "applyLink": "https://pgsindia-ncof.gov.in/pkvy/index.aspx",
//     },
//     {
//       "name": "National Beekeeping and Honey Mission",
//       "details":
//           "Promotes beekeeping for increased income and crop productivity.",
//       "benefits": "Training, subsidies, and equipment support.",
//       "eligibility": "All interested farmers.",
//       "application": "Contact local agriculture office.",
//       "documents": "Farmer ID, Aadhaar.",
//       "applyLink": "https://nbb.gov.in/",
//     },
//     {
//       "name": "Rashtriya Krishi Bazaar Yojana",
//       "details": "Supports agricultural produce marketing infrastructure.",
//       "benefits": "Better market linkages for farmers.",
//       "eligibility": "All farmers selling produce.",
//       "application": "Apply via state agriculture departments.",
//       "documents": "Farmer ID, land records.",
//       "applyLink": "https://agricoop.gov.in/",
//     },
//     {
//       "name": "National Mission on Agricultural Extension",
//       "details": "Strengthens extension services to educate farmers.",
//       "benefits": "Training, demonstration, and capacity building.",
//       "eligibility": "All farmers and extension workers.",
//       "application": "Register at agriculture extension centers.",
//       "documents": "Farmer ID, Aadhaar.",
//       "applyLink": "https://agricoop.gov.in/en/Mission-NMAET",
//     },
//     {
//       "name": "Pradhan Mantri Matsya Sampada Yojana",
//       "details": "Development of fisheries and aquaculture sector.",
//       "benefits":
//           "Financial assistance, infrastructure, and technology support.",
//       "eligibility": "Fishers and fish farmers.",
//       "application": "Apply via state fisheries departments.",
//       "documents": "Identity, fishing license.",
//       "applyLink": "https://pmmsy.dof.gov.in/",
//     },
//     {
//       "name": "National e-Governance Plan in Agriculture",
//       "details": "Digital services to farmers for better access to schemes.",
//       "benefits": "Information, subsidies, and market updates online.",
//       "eligibility": "All farmers with internet access.",
//       "application": "Register on AgriDigital portal.",
//       "documents": "Aadhaar, bank account.",
//       "applyLink": "https://agricoop.nic.in/en/National-e-Governance-Plan",
//     },
//     {
//       "name": "Pradhan Mantri Krishi Udaan Yojana",
//       "details": "Promotes agri-exports from India.",
//       "benefits": "Support for logistics, market linkages, and certifications.",
//       "eligibility": "Export-oriented farmers and exporters.",
//       "application": "Apply via APEDA or state agriculture offices.",
//       "documents": "Farmer ID, export licenses.",
//       "applyLink": "https://apeda.gov.in/",
//     },
//     {
//       "name": "National Mission on Oilseeds and Oil Palm",
//       "details": "Enhances production of oilseeds and oil palm.",
//       "benefits": "Financial incentives, quality seeds, and training.",
//       "eligibility": "All farmers growing oilseeds or oil palm.",
//       "application": "Register with state agriculture departments.",
//       "documents": "Land records, Aadhaar.",
//       "applyLink": "https://nmoop.gov.in/",
//     },
//     {
//       "name": "Sub-Mission on Seed and Planting Material",
//       "details": "Improves quality seed availability for crops.",
//       "benefits": "Subsidies for certified seeds and planting materials.",
//       "eligibility": "All farmers.",
//       "application": "Apply at local agriculture offices or online portal.",
//       "documents": "Farmer ID, land documents.",
//       "applyLink": "https://seednet.gov.in/",
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Agriculture Schemes",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.green,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: schemes.length,
//         itemBuilder: (context, index) {
//           final scheme = schemes[index];
//           return SchemeCard(scheme: scheme, color: Colors.green);
//         },
//       ),
//     );
//   }
// }

// // ------------------ SCHEME CARD WIDGET ------------------
// class SchemeCard extends StatefulWidget {
//   final Map<String, String> scheme;
//   final Color color;

//   const SchemeCard({required this.scheme, required this.color, super.key});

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
//     "Documents",
//   ];

//   String getSchemeInfo(int tabIndex) {
//     switch (tabIndex) {
//       case 0:
//         return widget.scheme['details'] ?? "";
//       case 1:
//         return widget.scheme['benefits'] ?? "";
//       case 2:
//         return widget.scheme['eligibility'] ?? "";
//       case 3:
//         return widget.scheme['application'] ?? "";
//       case 4:
//         return widget.scheme['documents'] ?? "";
//       default:
//         return "";
//     }
//   }

//   Future<void> _launchApplyLink(String? url) async {
//     if (url == null || url.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("No link available for this scheme")),
//       );
//       return;
//     }
//     final Uri uri = Uri.parse(url);
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri, mode: LaunchMode.externalApplication);
//     } else {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Could not open link: $url")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 16),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       elevation: 4,
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               widget.scheme['name'] ?? "",
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: widget.color,
//               ),
//             ),
//             const SizedBox(height: 8),
//             SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: Row(
//                 children: List.generate(
//                   tabs.length,
//                   (index) => Padding(
//                     padding: const EdgeInsets.only(right: 8),
//                     child: ChoiceChip(
//                       label: Text(tabs[index]),
//                       selected: selectedTab == index,
//                       onSelected: (val) {
//                         setState(() => selectedTab = index);
//                       },
//                       selectedColor: widget.color,
//                       backgroundColor: Colors.grey.shade200,
//                       labelStyle: TextStyle(
//                         color:
//                             selectedTab == index
//                                 ? Colors.white
//                                 : Colors.black87,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 12),
//             Text(
//               getSchemeInfo(selectedTab),
//               style: const TextStyle(fontSize: 14, height: 1.5),
//             ),
//             const SizedBox(height: 12),
//             Align(
//               alignment: Alignment.centerRight,
//               child: ElevatedButton.icon(
//                 onPressed: () => _launchApplyLink(widget.scheme['applyLink']),
//                 icon: const Icon(Icons.open_in_new, size: 18),
//                 label: const Text("Apply Now"),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: widget.color,
//                   foregroundColor: Colors.white,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 12),
//             Row(
//               children: List.generate(5, (index) {
//                 final starIndex = index + 1;
//                 return IconButton(
//                   onPressed:
//                       () => setState(() => userRating = starIndex.toDouble()),
//                   icon: Icon(
//                     Icons.star,
//                     color: userRating >= starIndex ? Colors.amber : Colors.grey,
//                   ),
//                   iconSize: 20,
//                   padding: EdgeInsets.zero,
//                   constraints: const BoxConstraints(),
//                 );
//               }),
//             ),
//             const SizedBox(height: 8),
//             Row(
//               children: const [
//                 _SocialIcon(
//                   icon: Icons.email,
//                   label: "Email",
//                   color: Colors.redAccent,
//                 ),
//                 _SocialIcon(
//                   icon: FontAwesomeIcons.facebook,
//                   label: "Facebook",
//                   color: Colors.blue,
//                 ),
//                 _SocialIcon(
//                   icon: FontAwesomeIcons.whatsapp,
//                   label: "WhatsApp",
//                   color: Colors.green,
//                 ),
//                 _SocialIcon(
//                   icon: FontAwesomeIcons.linkedin,
//                   label: "LinkedIn",
//                   color: Colors.blueAccent,
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ------------------ SOCIAL ICON WIDGET ------------------
// class _SocialIcon extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final Color color;

//   const _SocialIcon({
//     required this.icon,
//     required this.label,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(right: 16),
//       child: Column(
//         children: [
//           CircleAvatar(
//             backgroundColor: color.withOpacity(0.1),
//             child: Icon(icon, color: color, size: 18),
//           ),
//           const SizedBox(height: 4),
//           Text(label, style: const TextStyle(fontSize: 10)),
//         ],
//       ),
//     );
//   }
// }





import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class AgriculturePage extends StatefulWidget {
  const AgriculturePage({super.key});

  @override
  State<AgriculturePage> createState() => _AgriculturePageState();
}

class _AgriculturePageState extends State<AgriculturePage> {
  final List<Map<String, String>> schemes = [
    {
      "name": "PM-Kisan Samman Nidhi",
      "details": "Income support scheme providing Rs. 6000 per year to small farmers.",
      "benefits": "Direct cash transfer to farmer families.",
      "eligibility": "Small and marginal farmers with cultivable land.",
      "application": "Register online via PM-Kisan portal or local authorities.",
      "documents": "Aadhaar, land records, bank account details.",
      "link": "https://pmkisan.gov.in/"
    },
    {
      "name": "Soil Health Card Scheme",
      "details": "Provides soil health cards to farmers for better crop planning.",
      "benefits": "Improved crop productivity and soil management.",
      "eligibility": "All farmers in India.",
      "application": "Apply through local agriculture offices.",
      "documents": "Land documents, Aadhaar card.",
      "link": "https://soilhealth.dac.gov.in/"
    },
    {
      "name": "National Agriculture Market (e-NAM)",
      "details": "Digital platform for farmers to sell produce nationwide.",
      "benefits": "Better price discovery and market access.",
      "eligibility": "Registered farmers and traders.",
      "application": "Register on e-NAM portal or at mandis.",
      "documents": "Farmer ID, Aadhaar, bank account.",
      "link": "https://enam.gov.in/web/"
    },
    {
      "name": "Pradhan Mantri Fasal Bima Yojana",
      "details": "Crop insurance scheme for protection against crop loss.",
      "benefits": "Insurance cover for natural calamities, pests, diseases.",
      "eligibility": "All farmers growing notified crops.",
      "application": "Apply via insurance companies or bank during sowing.",
      "documents": "Kisan card, Aadhaar, crop details.",
      "link": "https://pmfby.gov.in/"
    },
    {
      "name": "Rashtriya Krishi Vikas Yojana",
      "details": "Boosts agricultural growth and infrastructure.",
      "benefits": "Financial assistance for irrigation, seeds, and technology.",
      "eligibility": "State governments implement for farmers.",
      "application": "Through state agriculture departments.",
      "documents": "Application as per state guidelines.",
      "link": "https://rkvy.nic.in/"
    },
    {
      "name": "National Mission on Sustainable Agriculture",
      "details": "Promotes sustainable agriculture and climate-resilient farming.",
      "benefits": "Technical support, subsidies, and training.",
      "eligibility": "All farmers in India.",
      "application": "Contact local agriculture extension centers.",
      "documents": "Farmer ID, land records.",
      "link": "https://nmsa.dac.gov.in/"
    },
    {
      "name": "Pradhan Mantri Krishi Sinchai Yojana",
      "details": "Irrigation scheme to expand cultivable area under irrigation.",
      "benefits": "Water efficiency, increased productivity.",
      "eligibility": "All farmers in India.",
      "application": "Register at local agriculture offices.",
      "documents": "Land documents, Aadhaar.",
      "link": "https://pmksy.gov.in/"
    },
    {
      "name": "Kisan Credit Card",
      "details": "Provides short-term credit to farmers for crop production.",
      "benefits": "Affordable loans for seeds, fertilizers, and equipment.",
      "eligibility": "Small and marginal farmers.",
      "application": "Apply at banks or cooperative societies.",
      "documents": "Aadhaar, land records, bank passbook.",
      "link": "https://pmmodiyojanaye.in/kisan-credit-card-online-apply/"
    },
    {
      "name": "Sub-Mission on Agroforestry",
      "details": "Encourages farmers to grow trees on farmland for income.",
      "benefits": "Financial incentives and technical guidance.",
      "eligibility": "Land-owning farmers.",
      "application": "Apply through state agriculture departments.",
      "documents": "Land records, Aadhaar.",
      "link": "https://agricoop.nic.in/en/Mission-SMAF"
    },
    {
      "name": "Mission for Integrated Development of Horticulture",
      "details": "Supports horticulture crops for income diversification.",
      "benefits": "Subsidies for cultivation and post-harvest management.",
      "eligibility": "Farmers growing horticulture crops.",
      "application": "Register via state horticulture offices.",
      "documents": "Land and crop records.",
      "link": "https://midh.gov.in/"
    },
    {
      "name": "National Food Security Mission",
      "details": "Increases production of rice, wheat, pulses, and cereals.",
      "benefits": "Financial support and technology for higher yield.",
      "eligibility": "Farmers cultivating target crops.",
      "application": "Apply through agriculture offices.",
      "documents": "Farmer ID, land records.",
      "link": "https://nfsm.gov.in/"
    },
    {
      "name": "Paramparagat Krishi Vikas Yojana",
      "details": "Promotes organic farming in clusters.",
      "benefits": "Technical support and certification for organic produce.",
      "eligibility": "Interested farmers in clusters.",
      "application": "Apply via state agriculture departments.",
      "documents": "Land ownership documents.",
      "link": "https://pgsindia-ncof.gov.in/pkvy/index.aspx"
    },
    {
      "name": "National Beekeeping and Honey Mission",
      "details": "Promotes beekeeping for income and crop productivity.",
      "benefits": "Training, subsidies, and equipment support.",
      "eligibility": "All interested farmers.",
      "application": "Contact local agriculture office.",
      "documents": "Farmer ID, Aadhaar.",
      "link": "https://nbb.gov.in/"
    },
    {
      "name": "Rashtriya Krishi Bazaar Yojana",
      "details": "Supports agricultural produce marketing infrastructure.",
      "benefits": "Better market linkages for farmers.",
      "eligibility": "All farmers selling produce.",
      "application": "Apply via state agriculture departments.",
      "documents": "Farmer ID, land records.",
      "link": "https://agricoop.gov.in/"
    },
    {
      "name": "National Mission on Agricultural Extension",
      "details": "Strengthens extension services to educate farmers.",
      "benefits": "Training, demonstration, and capacity building.",
      "eligibility": "All farmers and extension workers.",
      "application": "Register at agriculture extension centers.",
      "documents": "Farmer ID, Aadhaar.",
      "link": "https://agricoop.gov.in/en/Mission-NMAET"
    },
    {
      "name": "Pradhan Mantri Matsya Sampada Yojana",
      "details": "Development of fisheries and aquaculture sector.",
      "benefits": "Financial assistance, infrastructure, and technology.",
      "eligibility": "Fishers and fish farmers.",
      "application": "Apply via state fisheries departments.",
      "documents": "Identity, fishing license.",
      "link": "https://pmmsy.dof.gov.in/"
    },
    {
      "name": "National e-Governance Plan in Agriculture",
      "details": "Digital services to farmers for better access to schemes.",
      "benefits": "Information, subsidies, and market updates online.",
      "eligibility": "All farmers with internet access.",
      "application": "Register on AgriDigital portal.",
      "documents": "Aadhaar, bank account.",
      "link": "https://agricoop.nic.in/en/National-e-Governance-Plan"
    },
    {
      "name": "Pradhan Mantri Krishi Udaan Yojana",
      "details": "Promotes agri-exports from India.",
      "benefits": "Support for logistics, market linkages, and certifications.",
      "eligibility": "Export-oriented farmers and exporters.",
      "application": "Apply via APEDA or state agriculture offices.",
      "documents": "Farmer ID, export licenses.",
      "link": "https://apeda.gov.in/"
    },
    {
      "name": "National Mission on Oilseeds and Oil Palm",
      "details": "Enhances production of oilseeds and oil palm.",
      "benefits": "Financial incentives, quality seeds, and training.",
      "eligibility": "All farmers growing oilseeds or oil palm.",
      "application": "Register with state agriculture departments.",
      "documents": "Land records, Aadhaar.",
      "link": "https://nmoop.gov.in/"
    },
    {
      "name": "Sub-Mission on Seed and Planting Material",
      "details": "Improves quality seed availability for crops.",
      "benefits": "Subsidies for certified seeds and planting materials.",
      "eligibility": "All farmers.",
      "application": "Apply at local agriculture offices or online portal.",
      "documents": "Farmer ID, land documents.",
      "link": "https://seednet.gov.in/"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Agriculture Schemes", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return SchemeCard(scheme: scheme, color: Colors.green);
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
            const Row(
              children: [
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
