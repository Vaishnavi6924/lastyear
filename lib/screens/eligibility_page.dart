// import 'package:flutter/material.dart';
// import 'app_drawer.dart';

// class EligibilityPage extends StatefulWidget {
//   const EligibilityPage({super.key});

//   @override
//   State<EligibilityPage> createState() => _EligibilityPageState();
// }

// class _EligibilityPageState extends State<EligibilityPage> {
//   final _ageController = TextEditingController();
//   final _incomeController = TextEditingController();
//   String? _selectedCategory;
//   String result = '';

//   final List<String> categories = ['Student', 'Farmer', 'Entrepreneur', 'Women', 'Senior Citizen'];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Eligibility Checker')),
//       drawer: const AppDrawer(),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             const Text('Check if you are eligible for certain schemes',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
//             const SizedBox(height: 20),
//             TextField(
//               controller: _ageController,
//               decoration: const InputDecoration(labelText: 'Enter Age', border: OutlineInputBorder()),
//               keyboardType: TextInputType.number,
//             ),
//             const SizedBox(height: 15),
//             TextField(
//               controller: _incomeController,
//               decoration: const InputDecoration(labelText: 'Annual Income', border: OutlineInputBorder()),
//               keyboardType: TextInputType.number,
//             ),
//             const SizedBox(height: 15),
//             DropdownButtonFormField<String>(
//               decoration: const InputDecoration(labelText: 'Select Category', border: OutlineInputBorder()),
//               value: _selectedCategory,
//               items: categories.map((cat) => DropdownMenuItem(value: cat, child: Text(cat))).toList(),
//               onChanged: (value) => setState(() => _selectedCategory = value),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _checkEligibility,
//               style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 45)),
//               child: const Text('Check Eligibility'),
//             ),
//             const SizedBox(height: 20),
//             Text(result, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//           ],
//         ),
//       ),
//     );
//   }

//   void _checkEligibility() {
//     final age = int.tryParse(_ageController.text) ?? 0;
//     final income = int.tryParse(_incomeController.text) ?? 0;

//     if (_selectedCategory == null) {
//       setState(() => result = 'Please select a category.');
//       return;
//     }

//     if (age < 18) {
//       result = 'Not eligible — must be at least 18 years old.';
//     } else if (income > 800000) {
//       result = 'Income exceeds limit for most schemes.';
//     } else {
//       result = 'You are eligible for certain schemes! Explore more in the home section.';
//     }
//     setState(() {});
//   }
// }







import 'package:flutter/material.dart';
import 'app_drawer.dart';

class EligibilityPage extends StatefulWidget {
  const EligibilityPage({super.key});

  @override
  State<EligibilityPage> createState() => _EligibilityPageState();
}

class _EligibilityPageState extends State<EligibilityPage> {
  final _ageController = TextEditingController();
  final _incomeController = TextEditingController();
  String? _selectedCategory;
  String result = '';

  final List<String> categories = [
    'Student',
    'Farmer',
    'Entrepreneur',
    'Women',
    'Senior Citizen'
  ];

  // --- Sample Schemes List ---
  final Map<String, List<String>> eligibleSchemes = {
    'Student': [
      'National Scholarship Scheme',
      'AICTE Pragati Scholarship',
      'PM Scholarship for Students'
    ],
    'Farmer': [
      'PM Kisan Yojana',
      'Kisan Credit Card Scheme',
      'Soil Health Card Yojana'
    ],
    'Entrepreneur': [
      'Stand Up India Scheme',
      'MSME Loan Scheme',
      'Startup India Seed Fund'
    ],
    'Women': [
      'Beti Bachao Beti Padhao',
      'Mahila Samridhi Yojana',
      'Pradhan Mantri Mudra Yojana (Women)'
    ],
    'Senior Citizen': [
      'Varishta Pension Bima Yojana',
      'PM Vaya Vandana Yojana',
      'Senior Citizens Saving Scheme'
    ],
  };

  List<String> displayedSchemes = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Eligibility Checker'),
        backgroundColor: Colors.blueAccent,
        elevation: 4,
        centerTitle: true,
      ),
      drawer: const AppDrawer(),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Color(0xFFF8FAFC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.95),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Check if you are eligible for certain schemes',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 25),
                TextField(
                  controller: _ageController,
                  decoration: InputDecoration(
                    labelText: 'Enter Age',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    prefixIcon: const Icon(Icons.cake_outlined),
                    filled: true,
                    fillColor: Colors.blue.shade50,
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: _incomeController,
                  decoration: InputDecoration(
                    labelText: 'Annual Income',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    prefixIcon: const Icon(Icons.currency_rupee),
                    filled: true,
                    fillColor: Colors.blue.shade50,
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 15),
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Select Category',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    prefixIcon: const Icon(Icons.category_outlined),
                    filled: true,
                    fillColor: Colors.blue.shade50,
                  ),
                  value: _selectedCategory,
                  items: categories
                      .map((cat) =>
                          DropdownMenuItem(value: cat, child: Text(cat)))
                      .toList(),
                  onChanged: (value) =>
                      setState(() => _selectedCategory = value),
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  onPressed: _checkEligibility,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    elevation: 5,
                  ),
                  child: const Text(
                    'Check Eligibility',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 25),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  child: Text(
                    result,
                    key: ValueKey<String>(result),
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),
                if (displayedSchemes.isNotEmpty) _buildSchemesList(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSchemesList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Eligible Schemes:",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.blueAccent,
          ),
        ),
        const SizedBox(height: 10),
        ...displayedSchemes.map(
          (scheme) => Container(
            margin: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: Colors.lightBlueAccent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blueAccent.withOpacity(0.3)),
            ),
            child: ListTile(
              leading: const Icon(Icons.star_rounded, color: Colors.blueAccent),
              title: Text(
                scheme,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _checkEligibility() {
    final age = int.tryParse(_ageController.text) ?? 0;
    final income = int.tryParse(_incomeController.text) ?? 0;

    if (_selectedCategory == null) {
      setState(() {
        result = 'Please select a category.';
        displayedSchemes = [];
      });
      return;
    }

    if (age < 18) {
      result = 'Not eligible — must be at least 18 years old.';
      displayedSchemes = [];
    } else if (income > 800000) {
      result = 'Income exceeds limit for most schemes.';
      displayedSchemes = [];
    } else {
      result = 'You are eligible for certain schemes! 🎉';
      displayedSchemes = eligibleSchemes[_selectedCategory] ?? [];
    }
    setState(() {});
  }
}
