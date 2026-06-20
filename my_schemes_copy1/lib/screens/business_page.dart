// import 'package:flutter/material.dart';

// class BusinessPage extends StatelessWidget {
//   final List<Map<String, String>> schemes = [
//     {
//       'title': 'Startup India',
//       'description': 'Promotes entrepreneurship with funding and tax benefits.'
//     },
//     {
//       'title': 'Make in India',
//       'description': 'Encourages manufacturing and job creation in India.'
//     },
//     {
//       'title': 'Mudra Yojana',
//       'description': 'Offers loans up to ₹10 lakh to small and micro enterprises.'
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Business & Entrepreneurship')),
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
//           color: Colors.purple.shade50,
//           child: ListTile(
//             leading: const Icon(Icons.business_center, color: Colors.purple),
//             title: Text(scheme['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
//             subtitle: Text(scheme['description']!),
//           ),
//         );
//       },
//     );
//   }
// }






import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_schemes_copy1/screens/education_page.dart';
//import 'scheme_card.dart'; // Reuse SchemeCard widget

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
      "documents": "Incorporation certificate, PAN, project proposal."
    },
    {
      "name": "Stand Up India",
      "details": "Facilitates bank loans to women and SC/ST entrepreneurs.",
      "benefits": "Collateral-free loans between Rs. 10 lakhs and Rs. 1 crore.",
      "eligibility": "SC/ST or women entrepreneurs.",
      "application": "Apply at banks through Stand Up India portal.",
      "documents": "Aadhaar, business plan, PAN, bank account."
    },
    {
      "name": "MSME Scheme",
      "details": "Supports Micro, Small & Medium Enterprises with loans and incentives.",
      "benefits": "Financial assistance, subsidies, marketing support.",
      "eligibility": "Registered MSME businesses in India.",
      "application": "Apply online through MSME Ministry portal.",
      "documents": "Udyog Aadhaar registration, PAN, bank account."
    },
    {
      "name": "Atal Innovation Mission",
      "details": "Promotes entrepreneurship and innovation among youth and startups.",
      "benefits": "Incubation, funding, mentorship, innovation hubs.",
      "eligibility": "Startups, schools, and entrepreneurs.",
      "application": "Register through AIM portal.",
      "documents": "Project proposal, Aadhaar, business details."
    },
    {
      "name": "Credit Guarantee Fund Scheme",
      "details": "Provides credit guarantees to collateral-free loans to MSMEs.",
      "benefits": "Easier access to bank loans.",
      "eligibility": "MSMEs with collateral-free loans.",
      "application": "Apply via banks offering CGTMSE loans.",
      "documents": "Udyog Aadhaar, bank documents."
    },
    {
      "name": "National Small Industries Corporation (NSIC) Scheme",
      "details": "Supports MSMEs through credit, marketing, and technology support.",
      "benefits": "Loans, supply chain support, export assistance.",
      "eligibility": "Small businesses registered with NSIC.",
      "application": "Apply via NSIC online portal.",
      "documents": "Registration certificate, PAN, project plan."
    },
    {
      "name": "Trade Related Entrepreneurship Assistance and Development",
      "details": "Promotes entrepreneurship among marginalized groups.",
      "benefits": "Financial assistance, training, and advisory services.",
      "eligibility": "Women, SC/ST entrepreneurs.",
      "application": "Apply via TREAD portal.",
      "documents": "Aadhaar, business plan, bank account."
    },
    {
      "name": "Credit Linked Capital Subsidy for Technology Upgradation",
      "details": "Provides capital subsidy for technology upgradation of MSMEs.",
      "benefits": "15% capital subsidy on technology purchase.",
      "eligibility": "MSMEs planning technology upgrade.",
      "application": "Apply via banks or project approval agency.",
      "documents": "Project report, bank documents, PAN."
    },
    {
      "name": "Market Development Assistance Scheme",
      "details": "Assists MSMEs in marketing and exports.",
      "benefits": "Financial support for trade fairs, exhibitions, and marketing.",
      "eligibility": "Registered MSMEs with export potential.",
      "application": "Apply through MSME Ministry.",
      "documents": "Udyog Aadhaar, export documents."
    },
    {
      "name": "Cluster Development Programme",
      "details": "Supports MSMEs in clusters to improve productivity and competitiveness.",
      "benefits": "Financial aid, technology, training, marketing support.",
      "eligibility": "MSME units in identified clusters.",
      "application": "Apply via Ministry of MSME or state offices.",
      "documents": "Cluster registration, Udyog Aadhaar."
    },
    {
      "name": "Venture Capital Assistance Scheme",
      "details": "Promotes venture funding for startups and SMEs.",
      "benefits": "Equity funding and mentoring.",
      "eligibility": "Registered startups and SMEs.",
      "application": "Apply through VC funds approved by Government.",
      "documents": "Business plan, incorporation certificate."
    },
    {
      "name": "Technology Upgradation Fund Scheme",
      "details": "Promotes modernization of MSMEs with updated technology.",
      "benefits": "Subsidy for purchasing new machinery and technology.",
      "eligibility": "MSME registered units.",
      "application": "Apply through banks or nodal agencies.",
      "documents": "Project report, PAN, bank account."
    },
    {
      "name": "Export Promotion Capital Goods Scheme",
      "details": "Encourages exporters to upgrade technology and increase exports.",
      "benefits": "Duty-free import of capital goods.",
      "eligibility": "Exporting companies.",
      "application": "Apply via DGFT portal.",
      "documents": "IEC code, PAN, project details."
    },
    {
      "name": "National Entrepreneurship Awards",
      "details": "Recognizes outstanding entrepreneurs in India.",
      "benefits": "Recognition, mentoring, and awards.",
      "eligibility": "Entrepreneurs across sectors.",
      "application": "Apply online at NEA portal.",
      "documents": "Business registration, PAN."
    },
    {
      "name": "Pradhan Mantri Mudra Yojana",
      "details": "Provides loans to non-corporate, non-farm small businesses.",
      "benefits": "Loan up to Rs. 10 lakh without collateral.",
      "eligibility": "Small business owners.",
      "application": "Apply through banks or MUDRA portal.",
      "documents": "Aadhaar, business plan, bank account."
    },
    {
      "name": "Support to Training and Employment Programme for Women (STEP)",
      "details": "Promotes self-employment and skill development for women.",
      "benefits": "Training, financial support, and employment assistance.",
      "eligibility": "Women aged 18 and above.",
      "application": "Apply through local implementing agencies.",
      "documents": "Aadhaar, educational certificates."
    },
    {
      "name": "National Scheduled Castes Finance and Development Corporation",
      "details": "Provides financial assistance to SC entrepreneurs.",
      "benefits": "Loans, grants, and subsidy support.",
      "eligibility": "SC entrepreneurs with viable projects.",
      "application": "Apply via NSCFDC portal.",
      "documents": "Caste certificate, project report, PAN."
    },
    {
      "name": "National Backward Classes Finance and Development Corporation",
      "details": "Supports entrepreneurship among OBCs.",
      "benefits": "Financial aid, loans, and capacity building.",
      "eligibility": "OBC entrepreneurs.",
      "application": "Apply via NBCFDC portal.",
      "documents": "Caste certificate, project plan."
    },
    {
      "name": "Credit Guarantee Fund Trust for Micro and Small Enterprises",
      "details": "Provides guarantee for collateral-free loans to MSMEs.",
      "benefits": "Improved loan access.",
      "eligibility": "MSMEs availing bank loans.",
      "application": "Apply through CGTMSE registered banks.",
      "documents": "Udyog Aadhaar, bank documents."
    },
    {
      "name": "Cluster Development Fund",
      "details": "Supports MSME clusters with common infrastructure.",
      "benefits": "Funding for shared facilities and technology upgrades.",
      "eligibility": "MSME units in clusters.",
      "application": "Apply through Ministry of MSME/state offices.",
      "documents": "Cluster registration, project plan."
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
