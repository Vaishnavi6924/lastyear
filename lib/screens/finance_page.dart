// import 'package:flutter/material.dart';

// class FinancePage extends StatelessWidget {
//   final List<Map<String, String>> schemes = [
//     {
//       'title': 'Jan Dhan Yojana',
//       'description': 'Ensures financial inclusion by providing bank accounts to every household.'
//     },
//     {
//       'title': 'Atal Pension Yojana',
//       'description': 'Provides pension benefits to workers in the unorganized sector.'
//     },
//     {
//       'title': 'PM Vaya Vandana Yojana',
//       'description': 'Pension scheme for senior citizens with assured returns.'
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Banking & Financial Services')),
//       body: ListView.builder(
//         itemCount: schemes.length,
//         itemBuilder: (context, index) {
//           final scheme = schemes[index];
//           return Card(
//             margin: const EdgeInsets.all(10),
//             color: Colors.indigo.shade50,
//             child: ListTile(
//               leading: const Icon(Icons.account_balance_wallet, color: Colors.indigo),
//               title: Text(scheme['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
//               subtitle: Text(scheme['description']!),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class FinancePage extends StatefulWidget {
  const FinancePage({super.key});

  @override
  State<FinancePage> createState() => _FinancePageState();
}

class _FinancePageState extends State<FinancePage> {
  final List<Map<String, String>> schemes = [
    {
      "name": "Pradhan Mantri Jan Dhan Yojana (PMJDY)",
      "details": "Ensures financial inclusion by providing bank accounts to every household.",
      "benefits": "Zero balance account, insurance, overdraft facility.",
      "eligibility": "All Indian citizens above 10 years of age.",
      "application": "https://pmjdy.gov.in/",
      "documents": "Aadhaar, PAN, or Voter ID."
    },
    {
      "name": "Atal Pension Yojana (APY)",
      "details": "Provides pension benefits to workers in the unorganized sector.",
      "benefits": "Monthly pension after 60 years based on contributions.",
      "eligibility": "Indian citizens aged 18–40 years.",
      "application": "https://www.npscra.nsdl.co.in/scheme-details.php",
      "documents": "Aadhaar, bank account details."
    },
    {
      "name": "Pradhan Mantri Vaya Vandana Yojana (PMVVY)",
      "details": "Pension scheme for senior citizens with assured returns.",
      "benefits": "Guaranteed 7.4% annual return for 10 years.",
      "eligibility": "Citizens aged 60 years and above.",
      "application": "https://licindia.in/",
      "documents": "Age proof, Aadhaar, bank details."
    },
    {
      "name": "National Pension System (NPS)",
      "details": "Voluntary long-term retirement savings scheme.",
      "benefits": "Tax benefits and pension after retirement.",
      "eligibility": "Indian citizens aged 18–70 years.",
      "application": "https://enps.nsdl.com/eNPS/NationalPensionSystem.html",
      "documents": "PAN, Aadhaar, bank account."
    },
    {
      "name": "Sukanya Samriddhi Yojana (SSY)",
      "details": "Savings scheme for the girl child.",
      "benefits": "High interest rate and tax exemption under 80C.",
      "eligibility": "Parents of girl child below 10 years.",
      "application": "https://www.india.gov.in/sukanya-samriddhi-yojana",
      "documents": "Birth certificate, Aadhaar, PAN."
    },
    {
      "name": "Senior Citizen Savings Scheme (SCSS)",
      "details": "Government-backed savings plan for senior citizens.",
      "benefits": "High interest rate, quarterly payouts.",
      "eligibility": "Citizens aged 60 years or retired persons aged 55–60.",
      "application": "https://www.india.gov.in/senior-citizens-savings-scheme",
      "documents": "Age proof, PAN, Aadhaar."
    },
    {
      "name": "Kisan Credit Card (KCC)",
      "details": "Provides credit support to farmers.",
      "benefits": "Low-interest loans for agricultural needs.",
      "eligibility": "Farmers engaged in agriculture or allied activities.",
      "application": "https://www.pmkisan.gov.in/",
      "documents": "Land ownership proof, Aadhaar."
    },
    {
      "name": "Stand Up India Scheme",
      "details": "Supports entrepreneurship among women and SC/ST categories.",
      "benefits": "Bank loans between ₹10 lakh to ₹1 crore.",
      "eligibility": "Women and SC/ST entrepreneurs.",
      "application": "https://www.standupmitra.in/",
      "documents": "Business plan, caste certificate."
    },
    {
      "name": "Pradhan Mantri Mudra Yojana (PMMY)",
      "details": "Offers financial assistance to micro and small businesses.",
      "benefits": "Loans up to ₹10 lakh without collateral.",
      "eligibility": "Non-corporate, small/micro enterprises.",
      "application": "https://www.mudra.org.in/",
      "documents": "Business proof, Aadhaar, PAN."
    },
    {
      "name": "Micro Units Development and Refinance Agency (MUDRA Bank)",
      "details": "Provides funding to micro enterprises.",
      "benefits": "Refinancing support through banks.",
      "eligibility": "Small business owners.",
      "application": "https://www.mudra.org.in/",
      "documents": "Business proof, ID proof."
    },
    {
      "name": "Pradhan Mantri Suraksha Bima Yojana (PMSBY)",
      "details": "Accident insurance scheme for savings account holders.",
      "benefits": "₹2 lakh insurance at ₹12/year premium.",
      "eligibility": "Ages 18–70 with bank account.",
      "application": "https://jansuraksha.gov.in/Forms-PMSBY.aspx",
      "documents": "Aadhaar, bank account."
    },
    {
      "name": "Pradhan Mantri Jeevan Jyoti Bima Yojana (PMJJBY)",
      "details": "Life insurance scheme for savings account holders.",
      "benefits": "₹2 lakh insurance at ₹330/year premium.",
      "eligibility": "Ages 18–50 with bank account.",
      "application": "https://jansuraksha.gov.in/Forms-PMJJBY.aspx",
      "documents": "Aadhaar, bank account."
    },
    {
      "name": "Digital India Initiative",
      "details": "Promotes digital payments and financial literacy.",
      "benefits": "Encourages cashless transactions.",
      "eligibility": "All citizens with digital accounts.",
      "application": "https://www.digitalindia.gov.in/",
      "documents": "Aadhaar, mobile number."
    },
    {
      "name": "PM Street Vendor’s AtmaNirbhar Nidhi (PM SVANidhi)",
      "details": "Micro-credit facility for street vendors.",
      "benefits": "Loans up to ₹10,000 with cashback rewards.",
      "eligibility": "Street vendors with valid ID.",
      "application": "https://pmsvanidhi.mohua.gov.in/",
      "documents": "Vendor ID, Aadhaar."
    },
    {
      "name": "Pradhan Mantri Kisan Samman Nidhi (PM-KISAN)",
      "details": "Income support to farmers.",
      "benefits": "₹6,000 per year in three installments.",
      "eligibility": "Small and marginal farmers.",
      "application": "https://pmkisan.gov.in/",
      "documents": "Land papers, Aadhaar, bank details."
    },
    {
      "name": "Credit Guarantee Fund Trust for Micro and Small Enterprises (CGTMSE)",
      "details": "Credit guarantee for collateral-free loans.",
      "benefits": "Loan security for MSEs.",
      "eligibility": "Micro and small enterprises.",
      "application": "https://www.cgtmse.in/",
      "documents": "Business proof, Aadhaar, PAN."
    },
    {
      "name": "Deen Dayal Antyodaya Yojana (DAY-NRLM)",
      "details": "Empowers rural poor through self-help groups.",
      "benefits": "Skill training and microcredit.",
      "eligibility": "Rural poor households.",
      "application": "https://aajeevika.gov.in/",
      "documents": "Aadhaar, SHG registration."
    },
    {
      "name": "National Small Industries Corporation (NSIC) Subsidy Scheme",
      "details": "Financial support to small industries.",
      "benefits": "Credit facilitation, subsidies, marketing.",
      "eligibility": "Registered MSMEs.",
      "application": "https://www.nsic.co.in/",
      "documents": "MSME certificate, PAN."
    },
    {
      "name": "Women Entrepreneurship Platform (WEP)",
      "details": "Encourages women entrepreneurs through financial and mentorship support.",
      "benefits": "Networking, funding, mentorship.",
      "eligibility": "Women entrepreneurs.",
      "application": "https://wep.gov.in/",
      "documents": "Business proof, Aadhaar."
    },
    {
      "name": "Startup India Scheme",
      "details": "Encourages innovation and startup ecosystem.",
      "benefits": "Tax benefits, funding, mentorship.",
      "eligibility": "Recognized startups under DIPP.",
      "application": "https://www.startupindia.gov.in/",
      "documents": "Startup registration, PAN."
    },
  ];

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not open $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Banking & Financial Services', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            color: Colors.indigo.shade50,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(scheme['name']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(scheme['details']!),
                  const SizedBox(height: 8),
                  Text("Benefits: ${scheme['benefits']}"),
                  Text("Eligibility: ${scheme['eligibility']}"),
                  Text("Documents: ${scheme['documents']}"),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () => _launchURL(scheme['application']!),
                    child: const Text("Apply Now"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

