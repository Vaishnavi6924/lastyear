// import 'package:cloud_firestore/cloud_firestore.dart';

// class EligibilityService {
//   static Future<List<Map<String, dynamic>>> getEligibleSchemes({
//     required String role,
//     required String category,
//   }) async {
//     final firestore = FirebaseFirestore.instance;
//     final List<Map<String, dynamic>> eligibleSchemes = [];

//     try {
//       // ✅ Fetch all schemes from your existing "schemes" collection
//       final snapshot = await firestore.collection('schemes').get();

//       for (var doc in snapshot.docs) {
//         final data = doc.data();

//         // Check if role or category matches eligibility
//         final eligibleRoles = List<String>.from(data['eligibleRoles'] ?? []);
//         final eligibleCategories = List<String>.from(data['eligibleCategories'] ?? []);

//         if (eligibleRoles.contains(role) || eligibleCategories.contains(category)) {
//           eligibleSchemes.add({
//             'id': doc.id,
//             ...data,
//           });
//         }
//       }
//     } catch (e) {
//       print("Error fetching eligible schemes: $e");
//     }

//     return eligibleSchemes;
//   }
// }

// lib/services/eligibility_service.dart
class EligibilityService {
  /// Returns list of schemes user is eligible for
  static Future<List<Map<String, dynamic>>> getEligibleSchemes({
    required String role,
    required String category,
  }) async {
    // --- All schemes from your domains (Education, Finance, Health, etc.) ---
    final allSchemes = [
      {
        'name': 'National Scholarship Scheme',
        'description': 'Financial aid for students pursuing higher education.',
        'domain': 'Education',
        'eligibleRoles': ['Student'],
        'categories': ['General', 'OBC', 'SC', 'ST'],
      },
      {
        'name': 'Startup India Scheme',
        'description': 'Encourages entrepreneurship with tax benefits.',
        'domain': 'Finance',
        'eligibleRoles': ['Businessman', 'Other'],
        'categories': ['General', 'OBC'],
      },
      {
        'name': 'PM Kisan Samman Nidhi',
        'description': '₹6000 annual income support for small farmers.',
        'domain': 'Agriculture',
        'eligibleRoles': ['Farmer'],
        'categories': ['General', 'OBC', 'SC', 'ST'],
      },
      {
        'name': 'Fit India Movement',
        'description': 'Promotes sports and physical fitness for all citizens.',
        'domain': 'Health',
        'eligibleRoles': ['Sportsman', 'Student', 'Other'],
        'categories': ['All'],
      },
      {
        'name': 'Ayushman Bharat Yojana',
        'description': 'Free health coverage for families below poverty line.',
        'domain': 'Health',
        'eligibleRoles': ['Other', 'Farmer'],
        'categories': ['OBC', 'SC', 'ST'],
      },
      {
        'name': 'Incredible India Tourism Campaign',
        'description': 'Promotes domestic tourism with travel incentives.',
        'domain': 'Travel',
        'eligibleRoles': ['Other', 'Businessman'],
        'categories': ['All'],
      },
      {
        'name': 'Mudra Loan Scheme',
        'description':
            'Provides loans up to ₹10 lakh to non-corporate small businesses.',
        'domain': 'Finance',
        'eligibleRoles': ['Businessman', 'Other'],
        'categories': ['General', 'OBC', 'SC', 'ST'],
      },
      {
        'name': 'Khelo India Programme',
        'description':
            'Scholarships and training support for talented young athletes.',
        'domain': 'Sports',
        'eligibleRoles': ['Sportsman', 'Student'],
        'categories': ['All'],
      },
    ];

    // --- Filtering logic ---
    final filteredSchemes =
        allSchemes.where((scheme) {
          // final roleMatch = scheme['eligibleRoles'].contains(role);
          final roleMatch =
              (scheme['eligibleRoles'] != null &&
                  scheme['eligibleRoles'].toString().contains(role));

          final categoryList = scheme['categories'] as List<String>;
          final categoryMatch =
              categoryList.contains(category) || categoryList.contains('All');
          return roleMatch && categoryMatch;
        }).toList();

    // --- Simulate a small delay ---
    await Future.delayed(const Duration(milliseconds: 400));

    return filteredSchemes;
  }
}
