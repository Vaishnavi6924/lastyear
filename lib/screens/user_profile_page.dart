// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:my_schemes_copy1/services/eligibility_service.dart';

// class UserProfilePage extends StatefulWidget {
//   const UserProfilePage({super.key});

//   @override
//   State<UserProfilePage> createState() => _UserProfilePageState();
// }

// class _UserProfilePageState extends State<UserProfilePage> {
//   final _formKey = GlobalKey<FormState>();
//   File? _profileImage;
//   final _picker = ImagePicker();

//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _mobileController = TextEditingController();
//   final TextEditingController _categoryController = TextEditingController();
//   final TextEditingController _aadhaarController = TextEditingController();
//   final TextEditingController _panController = TextEditingController();

//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   final List<String> userRoles = [
//     'Student',
//     'Businessman',
//     'Farmer',
//     'Sportsman',
//     'Other',
//   ];

//   String? _selectedRole;

//   @override
//   void initState() {
//     super.initState();
//     _loadUserProfile();
//   }

//   Future<void> _loadUserProfile() async {
//     try {
//       final uid = _auth.currentUser?.uid ?? 'demo_user';
//       final doc = await _firestore.collection('users').doc(uid).get();
//       if (doc.exists) {
//         final data = doc.data()!;
//         _nameController.text = data['name'] ?? '';
//         _mobileController.text = data['mobile'] ?? '';
//         _categoryController.text = data['category'] ?? '';
//         _aadhaarController.text = data['aadhaar'] ?? '';
//         _panController.text = data['pan'] ?? '';
//         _selectedRole = data['role'] ?? null;
//       }
//     } catch (e) {
//       print("Error loading profile: $e");
//     }
//   }

//   Future<void> _pickImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() {
//         _profileImage = File(pickedFile.path);
//       });
//     }
//   }

//   Future<void> _saveProfile() async {
//     if (_formKey.currentState!.validate()) {
//       try {
//         final uid = _auth.currentUser?.uid ?? 'demo_user';
//         await _firestore.collection('users').doc(uid).set({
//           'name': _nameController.text.trim(),
//           'mobile': _mobileController.text.trim(),
//           'category': _categoryController.text.trim(),
//           'aadhaar': _aadhaarController.text.trim(),
//           'pan': _panController.text.trim(),
//           'role': _selectedRole ?? '',
//           // profileImage: Add later if uploading to Firebase Storage
//         });

//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Profile saved successfully!')),
//         );
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error saving profile: $e')),
//         );
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('User Profile', style: TextStyle(fontWeight: FontWeight.bold)),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Form(
//               key: _formKey,
//               child: Column(
//                 children: [
//                   // Profile Photo
//                   GestureDetector(
//                     onTap: _pickImage,
//                     child: CircleAvatar(
//                       radius: 60,
//                       backgroundColor: Colors.grey.shade300,
//                       backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null,
//                       child: _profileImage == null
//                           ? const Icon(Icons.camera_alt, size: 50, color: Colors.white70)
//                           : null,
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   // Name
//                   TextFormField(
//                     controller: _nameController,
//                     decoration: const InputDecoration(
//                       labelText: 'Full Name',
//                       border: OutlineInputBorder(),
//                       prefixIcon: Icon(Icons.person),
//                     ),
//                     validator: (value) => value!.isEmpty ? 'Please enter your name' : null,
//                   ),
//                   const SizedBox(height: 16),

//                   // Category
//                   TextFormField(
//                     controller: _categoryController,
//                     decoration: const InputDecoration(
//                       labelText: 'Category (General/OBC/SC/ST)',
//                       border: OutlineInputBorder(),
//                       prefixIcon: Icon(Icons.category),
//                     ),
//                     validator: (value) => value!.isEmpty ? 'Please enter category' : null,
//                   ),
//                   const SizedBox(height: 16),

//                   // User Role
//                   DropdownButtonFormField<String>(
//                     value: _selectedRole,
//                     decoration: const InputDecoration(
//                       labelText: 'User Role',
//                       border: OutlineInputBorder(),
//                       prefixIcon: Icon(Icons.person_outline),
//                     ),
//                     items: userRoles.map((role) {
//                       return DropdownMenuItem<String>(
//                         value: role,
//                         child: Text(role),
//                       );
//                     }).toList(),
//                     onChanged: (value) {
//                       setState(() {
//                         _selectedRole = value;
//                       });
//                     },
//                     validator: (value) => value == null || value.isEmpty ? 'Please select role' : null,
//                   ),
//                   const SizedBox(height: 16),

//                   // Mobile
//                   TextFormField(
//                     controller: _mobileController,
//                     keyboardType: TextInputType.phone,
//                     decoration: const InputDecoration(
//                       labelText: 'Mobile Number',
//                       border: OutlineInputBorder(),
//                       prefixIcon: Icon(Icons.phone),
//                     ),
//                     validator: (value) {
//                       if (value!.isEmpty) return 'Please enter mobile number';
//                       if (value.length != 10) return 'Enter a valid 10-digit number';
//                       return null;
//                     },
//                   ),
//                   const SizedBox(height: 16),

//                   // Aadhaar
//                   TextFormField(
//                     controller: _aadhaarController,
//                     keyboardType: TextInputType.number,
//                     decoration: const InputDecoration(
//                       labelText: 'Aadhaar Number',
//                       border: OutlineInputBorder(),
//                       prefixIcon: Icon(Icons.credit_card),
//                     ),
//                     validator: (value) {
//                       if (value!.isEmpty) return 'Please enter Aadhaar number';
//                       if (value.length != 12) return 'Enter a valid 12-digit Aadhaar';
//                       return null;
//                     },
//                   ),
//                   const SizedBox(height: 16),

//                   // PAN
//                   TextFormField(
//                     controller: _panController,
//                     decoration: const InputDecoration(
//                       labelText: 'PAN Card Number',
//                       border: OutlineInputBorder(),
//                       prefixIcon: Icon(Icons.credit_card),
//                     ),
//                     validator: (value) {
//                       if (value!.isEmpty) return 'Please enter PAN';
//                       if (value.length != 10) return 'Enter a valid 10-character PAN';
//                       return null;
//                     },
//                   ),
//                   const SizedBox(height: 30),

//                   // Save Button
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton.icon(
//                       onPressed: _saveProfile,
//                       icon: const Icon(Icons.save),
//                       label: const Text('Save Profile'),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blueAccent,
//                         padding: const EdgeInsets.symmetric(vertical: 14),
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 30),

//             // 🔹 Suggested Schemes Section
//             Text(
//               'Suggested Schemes for You',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue.shade800),
//             ),
//             const SizedBox(height: 10),

// FutureBuilder<List<Map<String, dynamic>>>(
//   future: EligibilityService.getEligibleSchemes(
//     role: _selectedRole ?? '',
//     category: _categoryController.text.trim(),
//   ),
//   builder: (context, snapshot) {
//     if (!snapshot.hasData) {
//       return const Padding(
//         padding: EdgeInsets.all(8.0),
//         child: Text('Loading schemes...'),
//       );
//     }

//     final schemes = snapshot.data!;
//     if (schemes.isEmpty) {
//       return const Padding(
//         padding: EdgeInsets.all(8.0),
//         child: Text('No schemes available for your profile.'),
//       );
//     }

//     return Column(
//       children: schemes.map((scheme) {
//         return Card(
//           color: Colors.blue.shade50,
//           margin: const EdgeInsets.symmetric(vertical: 6),
//           child: ListTile(
//             title: Text(scheme['name'] ?? ''),
//             subtitle: Text(scheme['description'] ?? ''),
//             trailing: const Icon(Icons.arrow_forward_ios),
//             onTap: () {
//               // You can navigate to your BusinessPage or scheme detail
//               // Navigator.push(context, MaterialPageRoute(builder: (_) => BusinessPage(scheme: scheme)));
//             },
//           ),
//         );
//       }).toList(),
//     );
//   },
// ),

//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_schemes_copy1/services/eligibility_service.dart';

class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  File? _profileImage;
  final _picker = ImagePicker();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  final TextEditingController _aadhaarController = TextEditingController();
  final TextEditingController _panController = TextEditingController();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final List<String> userRoles = [
    'Student',
    'Businessman',
    'Farmer',
    'Sportsman',
    'Other',
  ];

  String? _selectedRole;
  Future<List<Map<String, dynamic>>>? _eligibleFuture;

  late final AnimationController _entranceController;
  bool _isAnimationInitialized = false;

  @override
  void initState() {
    super.initState();
    try {
      _entranceController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 600),
      );
      _isAnimationInitialized = true;
      _entranceController.forward();
    } catch (e) {
      debugPrint("Animation controller init failed: $e");
    }
    _loadUserProfile();
  }

  @override
  void dispose() {
    if (_isAnimationInitialized) {
      _entranceController.dispose();
    }
    _nameController.dispose();
    _mobileController.dispose();
    _categoryController.dispose();
    _aadhaarController.dispose();
    _panController.dispose();
    super.dispose();
  }

  Future<void> _loadUserProfile() async {
    try {
      final uid = _auth.currentUser?.uid ?? 'demo_user';
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        final data = doc.data()!;
        _nameController.text = data['name'] ?? '';
        _mobileController.text = data['mobile'] ?? '';
        _categoryController.text = data['category'] ?? '';
        _aadhaarController.text = data['aadhaar'] ?? '';
        _panController.text = data['pan'] ?? '';
        _selectedRole = data['role'] ?? null;
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error loading profile: $e')));
    } finally {
      _loadEligibleSchemes();
    }
  }

  Future<void> _loadEligibleSchemes() async {
    setState(() {
      _eligibleFuture = EligibilityService.getEligibleSchemes(
        role: _selectedRole ?? '',
        category: _categoryController.text.trim(),
      );
    });
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      try {
        final uid = _auth.currentUser?.uid ?? 'demo_user';
        await _firestore.collection('users').doc(uid).set({
          'name': _nameController.text.trim(),
          'mobile': _mobileController.text.trim(),
          'category': _categoryController.text.trim(),
          'aadhaar': _aadhaarController.text.trim(),
          'pan': _panController.text.trim(),
          'role': _selectedRole ?? '',
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile saved successfully!')),
        );

        await _loadEligibleSchemes();
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error saving: $e')));
      }
    }
  }

  Widget _buildAnimatedAvatar() {
    if (!_isAnimationInitialized) {
      return GestureDetector(
        onTap: _pickImage,
        child: const CircleAvatar(
          radius: 60,
          backgroundColor: Colors.grey,
          child: Icon(Icons.person, size: 50, color: Colors.white),
        ),
      );
    }

    return ScaleTransition(
      scale: Tween(begin: 0.9, end: 1.0).animate(
        CurvedAnimation(parent: _entranceController, curve: Curves.elasticOut),
      ),
      child: GestureDetector(
        onTap: _pickImage,
        child: Stack(
          alignment: Alignment.bottomRight,
          children: [
            CircleAvatar(
              radius: 62,
              backgroundColor: Colors.grey.shade300,
              backgroundImage:
                  _profileImage != null ? FileImage(_profileImage!) : null,
              child:
                  _profileImage == null
                      ? const Icon(
                        Icons.camera_alt,
                        size: 50,
                        color: Colors.white70,
                      )
                      : null,
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(6),
              child: const Icon(Icons.edit, size: 16, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        filled: true,
        fillColor: Colors.white,
      ),
      keyboardType: keyboardType,
      validator: validator,
    );
  }

  Widget _buildSuggestedSchemeCard(Map<String, dynamic> scheme) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 3,
      color: Colors.white,
      child: ListTile(
        title: Text(
          scheme['name'] ?? 'Unnamed Scheme',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          scheme['description'] ?? '',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'User Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 5,
              color: Colors.blue.shade50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildAnimatedAvatar(),
                    const SizedBox(height: 16),
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          _buildTextField(
                            controller: _nameController,
                            label: 'Full Name',
                            icon: Icons.person,
                            validator:
                                (v) => v!.isEmpty ? 'Enter your name' : null,
                          ),
                          const SizedBox(height: 12),
                          _buildTextField(
                            controller: _mobileController,
                            label: 'Mobile Number',
                            icon: Icons.phone,
                            keyboardType: TextInputType.phone,
                            validator:
                                (v) =>
                                    v!.length != 10
                                        ? 'Enter valid number'
                                        : null,
                          ),
                          const SizedBox(height: 12),
                          _buildTextField(
                            controller: _categoryController,
                            label: 'Category (General/OBC/SC/ST)',
                            icon: Icons.group,
                          ),
                          const SizedBox(height: 12),
                          DropdownButtonFormField<String>(
                            value: _selectedRole,
                            decoration: InputDecoration(
                              labelText: 'User Role',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              prefixIcon: const Icon(Icons.work_outline),
                              filled: true,
                              fillColor: Colors.white,
                            ),
                            items:
                                userRoles
                                    .map(
                                      (role) => DropdownMenuItem(
                                        value: role,
                                        child: Text(role),
                                      ),
                                    )
                                    .toList(),
                            onChanged: (val) {
                              setState(() {
                                _selectedRole = val;
                              });
                              _loadEligibleSchemes();
                            },
                            validator:
                                (v) => v == null ? 'Please select role' : null,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: _saveProfile,
                            icon: const Icon(Icons.save),
                            label: const Text('Save Profile'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: 14,
                                horizontal: 24,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Suggested Schemes for You',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            FutureBuilder<List<Map<String, dynamic>>>(
              future: _eligibleFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.all(20),
                    child: CircularProgressIndicator(),
                  );
                }
                if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                }
                final data = snapshot.data ?? [];
                if (data.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text('No schemes found'),
                  );
                }
                return Column(
                  children:
                      data.map((s) => _buildSuggestedSchemeCard(s)).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
 }


}






// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:my_schemes_copy1/services/eligibility_service.dart';

// class UserProfilePage extends StatefulWidget {
//   const UserProfilePage({super.key});

//   @override
//   State<UserProfilePage> createState() => _UserProfilePageState();
// }

// class _UserProfilePageState extends State<UserProfilePage>
//     with SingleTickerProviderStateMixin {
//   final _formKey = GlobalKey<FormState>();
//   File? _profileImage;
//   final _picker = ImagePicker();

//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _mobileController = TextEditingController();
//   final TextEditingController _categoryController = TextEditingController();

//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   final List<String> userRoles = [
//     'Student',
//     'Businessman',
//     'Farmer',
//     'Sportsman',
//     'Other',
//   ];

//   String? _selectedRole;
//   Future<List<Map<String, dynamic>>>? _eligibleFuture;

//   late AnimationController _entranceController;
//   bool _isAnimationReady = false;

//   @override
//   void initState() {
//     super.initState();
//     try {
//       _entranceController = AnimationController(
//         vsync: this,
//         duration: const Duration(milliseconds: 700),
//       )..forward();
//       _isAnimationReady = true;
//     } catch (e) {
//       debugPrint("Animation init failed: $e");
//     }
//     _loadUserProfile();
//   }

//   @override
//   void dispose() {
//     if (_isAnimationReady) _entranceController.dispose();
//     _nameController.dispose();
//     _mobileController.dispose();
//     _categoryController.dispose();
//     super.dispose();
//   }

//   Future<void> _loadUserProfile() async {
//     try {
//       final uid = _auth.currentUser?.uid ?? 'demo_user';
//       final doc = await _firestore.collection('users').doc(uid).get();
//       if (doc.exists) {
//         final data = doc.data()!;
//         _nameController.text = data['name'] ?? '';
//         _mobileController.text = data['mobile'] ?? '';
//         _categoryController.text = data['category'] ?? '';
//         _selectedRole = data['role'] ?? null;
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error loading profile: $e')),
//       );
//     } finally {
//       _loadEligibleSchemes();
//     }
//   }

//   Future<void> _loadEligibleSchemes() async {
//     setState(() {
//       _eligibleFuture = EligibilityService.getEligibleSchemes(
//         role: _selectedRole ?? '',
//         category: _categoryController.text.trim(),
//       );
//     });
//   }

//   Future<void> _pickImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() => _profileImage = File(pickedFile.path));
//     }
//   }

//   Future<void> _saveProfile() async {
//     if (_formKey.currentState!.validate()) {
//       try {
//         final uid = _auth.currentUser?.uid ?? 'demo_user';
//         await _firestore.collection('users').doc(uid).set({
//           'name': _nameController.text.trim(),
//           'mobile': _mobileController.text.trim(),
//           'category': _categoryController.text.trim(),
//           'role': _selectedRole ?? '',
//         });
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Profile saved successfully!')),
//         );
//         await _loadEligibleSchemes();
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error saving profile: $e')),
//         );
//       }
//     }
//   }

//   Widget _buildAnimatedAvatar() {
//     if (!_isAnimationReady) {
//       return GestureDetector(
//         onTap: _pickImage,
//         child: const CircleAvatar(
//           radius: 60,
//           backgroundColor: Colors.grey,
//           child: Icon(Icons.person, size: 50, color: Colors.white),
//         ),
//       );
//     }

//     return ScaleTransition(
//       scale: Tween(begin: 0.9, end: 1.0).animate(
//         CurvedAnimation(parent: _entranceController, curve: Curves.elasticOut),
//       ),
//       child: GestureDetector(
//         onTap: _pickImage,
//         child: Stack(
//           alignment: Alignment.bottomRight,
//           children: [
//             CircleAvatar(
//               radius: 62,
//               backgroundColor: Colors.grey.shade300,
//               backgroundImage:
//                   _profileImage != null ? FileImage(_profileImage!) : null,
//               child: _profileImage == null
//                   ? const Icon(Icons.camera_alt, size: 50, color: Colors.white70)
//                   : null,
//             ),
//             Container(
//               decoration: const BoxDecoration(
//                 color: Colors.blueAccent,
//                 shape: BoxShape.circle,
//               ),
//               padding: const EdgeInsets.all(6),
//               child: const Icon(Icons.edit, size: 16, color: Colors.white),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required IconData icon,
//     TextInputType keyboardType = TextInputType.text,
//     String? Function(String?)? validator,
//   }) {
//     return TextFormField(
//       controller: controller,
//       decoration: InputDecoration(
//         labelText: label,
//         prefixIcon: Icon(icon),
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//         filled: true,
//         fillColor: Colors.white,
//       ),
//       keyboardType: keyboardType,
//       validator: validator,
//     );
//   }

//   Widget _buildSuggestedSchemeCard(Map<String, dynamic> scheme) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//       elevation: 3,
//       color: Colors.white,
//       child: ListTile(
//         title: Text(
//           scheme['name'] ?? 'Unnamed Scheme',
//           style: const TextStyle(fontWeight: FontWeight.bold),
//         ),
//         subtitle: Text(
//           scheme['description'] ?? '',
//           maxLines: 2,
//           overflow: TextOverflow.ellipsis,
//         ),
//         trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'User Profile',
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Card(
//               elevation: 5,
//               color: Colors.blue.shade50,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(14),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   children: [
//                     _buildAnimatedAvatar(),
//                     const SizedBox(height: 16),
//                     Form(
//                       key: _formKey,
//                       child: Column(
//                         children: [
//                           _buildTextField(
//                             controller: _nameController,
//                             label: 'Full Name',
//                             icon: Icons.person,
//                             validator: (v) =>
//                                 v!.isEmpty ? 'Enter your name' : null,
//                           ),
//                           const SizedBox(height: 12),
//                           _buildTextField(
//                             controller: _mobileController,
//                             label: 'Mobile Number',
//                             icon: Icons.phone,
//                             keyboardType: TextInputType.phone,
//                             validator: (v) =>
//                                 v!.length != 10 ? 'Enter valid number' : null,
//                           ),
//                           const SizedBox(height: 12),
//                           _buildTextField(
//                             controller: _categoryController,
//                             label: 'Category (General/OBC/SC/ST)',
//                             icon: Icons.group,
//                           ),
//                           const SizedBox(height: 12),
//                           DropdownButtonFormField<String>(
//                             value: _selectedRole,
//                             decoration: InputDecoration(
//                               labelText: 'User Role',
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                               prefixIcon: const Icon(Icons.work_outline),
//                               filled: true,
//                               fillColor: Colors.white,
//                             ),
//                             items: userRoles
//                                 .map(
//                                   (role) => DropdownMenuItem(
//                                     value: role,
//                                     child: Text(role),
//                                   ),
//                                 )
//                                 .toList(),
//                             onChanged: (val) {
//                               setState(() => _selectedRole = val);
//                               _loadEligibleSchemes();
//                             },
//                             validator: (v) =>
//                                 v == null ? 'Please select role' : null,
//                           ),
//                           const SizedBox(height: 16),
//                           ElevatedButton.icon(
//                             onPressed: _saveProfile,
//                             icon: const Icon(Icons.save),
//                             label: const Text('Save Profile'),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.blueAccent,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               padding: const EdgeInsets.symmetric(
//                                   vertical: 14, horizontal: 24),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             const Text(
//               'Suggested Schemes for You',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             FutureBuilder<List<Map<String, dynamic>>>(
//               future: _eligibleFuture,
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return const Padding(
//                     padding: EdgeInsets.all(20),
//                     child: CircularProgressIndicator(),
//                   );
//                 }
//                 if (snapshot.hasError) {
//                   return Text('Error: ${snapshot.error}');
//                 }
//                 final data = snapshot.data ?? [];
//                 if (data.isEmpty) {
//                   return const Padding(
//                     padding: EdgeInsets.all(8.0),
//                     child: Text('No schemes found'),
//                   );
//                 }
//                 return Column(
//                   children:
//                       data.map((s) => _buildSuggestedSchemeCard(s)).toList(),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// // }





// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:my_schemes_copy1/services/eligibility_service.dart';

// class UserProfilePage extends StatefulWidget {
//   const UserProfilePage({super.key});

//   @override
//   State<UserProfilePage> createState() => _UserProfilePageState();
// }

// class _UserProfilePageState extends State<UserProfilePage>
//     with SingleTickerProviderStateMixin {
//   final _formKey = GlobalKey<FormState>();
//   File? _profileImage;
//   final _picker = ImagePicker();

//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _mobileController = TextEditingController();
//   final TextEditingController _categoryController = TextEditingController();

//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   final List<String> userRoles = [
//     'Student',
//     'Businessman',
//     'Farmer',
//     'Sportsman',
//     'Other',
//   ];

//   String? _selectedRole;
//   Future<List<Map<String, dynamic>>>? _eligibleFuture;

//   late AnimationController _entranceController;
//   bool _isAnimationReady = false;

//   @override
//   void initState() {
//     super.initState();
//     _initializeAnimation();
//     _loadUserProfile();
//   }

//   void _initializeAnimation() {
//     try {
//       _entranceController = AnimationController(
//         vsync: this,
//         duration: const Duration(milliseconds: 700),
//       )..forward();
//       _isAnimationReady = true;
//     } catch (e) {
//       debugPrint("Animation init failed: $e");
//     }
//   }

//   @override
//   void dispose() {
//     if (_isAnimationReady) _entranceController.dispose();
//     _nameController.dispose();
//     _mobileController.dispose();
//     _categoryController.dispose();
//     super.dispose();
//   }

//   Future<void> _loadUserProfile() async {
//     try {
//       final uid = _auth.currentUser?.uid;
//       if (uid == null) {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(const SnackBar(content: Text('No user logged in!')));
//         return;
//       }

//       final doc = await _firestore.collection('users').doc(uid).get();
//       if (doc.exists) {
//         final data = doc.data()!;
//         _nameController.text = data['name'] ?? '';
//         _mobileController.text = data['mobile'] ?? '';
//         _categoryController.text = data['category'] ?? '';
//         _selectedRole = data['role'];
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Error loading profile: $e')));
//     } finally {
//       _loadEligibleSchemes();
//     }
//   }

//   Future<void> _loadEligibleSchemes() async {
//     setState(() {
//       _eligibleFuture = EligibilityService.getEligibleSchemes(
//         role: _selectedRole ?? '',
//         category: _categoryController.text.trim(),
//       );
//     });
//   }

//   Future<void> _pickImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() => _profileImage = File(pickedFile.path));
//     }
//   }

//   Future<void> _saveProfile() async {
//     if (!_formKey.currentState!.validate()) return;

//     final uid = _auth.currentUser?.uid;
//     if (uid == null) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text('User not logged in!')));
//       return;
//     }

//     try {
//       await _firestore.collection('users').doc(uid).set({
//         'name': _nameController.text.trim(),
//         'mobile': _mobileController.text.trim(),
//         'category': _categoryController.text.trim(),
//         'role': _selectedRole ?? '',
//         'updatedAt': FieldValue.serverTimestamp(),
//       }, SetOptions(merge: true));

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('✅ Profile saved successfully!'),
//           backgroundColor: Colors.green,
//         ),
//       );

//       await _loadEligibleSchemes();
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('❌ Error saving profile: $e'),
//           backgroundColor: Colors.redAccent,
//         ),
//       );
//     }
//   }

//   Widget _buildAnimatedAvatar() {
//     if (!_isAnimationReady) {
//       return GestureDetector(
//         onTap: _pickImage,
//         child: const CircleAvatar(
//           radius: 60,
//           backgroundColor: Colors.grey,
//           child: Icon(Icons.person, size: 50, color: Colors.white),
//         ),
//       );
//     }

//     return ScaleTransition(
//       scale: Tween(begin: 0.9, end: 1.0).animate(
//         CurvedAnimation(parent: _entranceController, curve: Curves.elasticOut),
//       ),
//       child: GestureDetector(
//         onTap: _pickImage,
//         child: Stack(
//           alignment: Alignment.bottomRight,
//           children: [
//             CircleAvatar(
//               radius: 62,
//               backgroundColor: Colors.grey.shade300,
//               backgroundImage:
//                   _profileImage != null ? FileImage(_profileImage!) : null,
//               child:
//                   _profileImage == null
//                       ? const Icon(
//                         Icons.camera_alt,
//                         size: 50,
//                         color: Colors.white70,
//                       )
//                       : null,
//             ),
//             Container(
//               decoration: const BoxDecoration(
//                 color: Colors.blueAccent,
//                 shape: BoxShape.circle,
//               ),
//               padding: const EdgeInsets.all(6),
//               child: const Icon(Icons.edit, size: 16, color: Colors.white),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required IconData icon,
//     TextInputType keyboardType = TextInputType.text,
//     String? Function(String?)? validator,
//   }) {
//     return TextFormField(
//       controller: controller,
//       decoration: InputDecoration(
//         labelText: label,
//         prefixIcon: Icon(icon),
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//         filled: true,
//         fillColor: Colors.white,
//       ),
//       keyboardType: keyboardType,
//       validator: validator,
//     );
//   }

//   Widget _buildSuggestedSchemeCard(Map<String, dynamic> scheme) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//       elevation: 3,
//       color: Colors.white,
//       child: ListTile(
//         title: Text(
//           scheme['name'] ?? 'Unnamed Scheme',
//           style: const TextStyle(fontWeight: FontWeight.bold),
//         ),
//         subtitle: Text(
//           scheme['description'] ?? '',
//           maxLines: 2,
//           overflow: TextOverflow.ellipsis,
//         ),
//         trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'User Profile',
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Card(
//               elevation: 5,
//               color: Colors.blue.shade50,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(14),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   children: [
//                     _buildAnimatedAvatar(),
//                     const SizedBox(height: 16),
//                     Form(
//                       key: _formKey,
//                       child: Column(
//                         children: [
//                           _buildTextField(
//                             controller: _nameController,
//                             label: 'Full Name',
//                             icon: Icons.person,
//                             validator:
//                                 (v) => v!.isEmpty ? 'Enter your name' : null,
//                           ),
//                           const SizedBox(height: 12),
//                           _buildTextField(
//                             controller: _mobileController,
//                             label: 'Mobile Number',
//                             icon: Icons.phone,
//                             keyboardType: TextInputType.phone,
//                             validator:
//                                 (v) =>
//                                     v!.length != 10
//                                         ? 'Enter valid number'
//                                         : null,
//                           ),
//                           const SizedBox(height: 12),
//                           _buildTextField(
//                             controller: _categoryController,
//                             label: 'Category (General/OBC/SC/ST)',
//                             icon: Icons.group,
//                           ),
//                           const SizedBox(height: 12),
//                           DropdownButtonFormField<String>(
//                             value: _selectedRole,
//                             decoration: InputDecoration(
//                               labelText: 'User Role',
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                               prefixIcon: const Icon(Icons.work_outline),
//                               filled: true,
//                               fillColor: Colors.white,
//                             ),
//                             items:
//                                 userRoles
//                                     .map(
//                                       (role) => DropdownMenuItem(
//                                         value: role,
//                                         child: Text(role),
//                                       ),
//                                     )
//                                     .toList(),
//                             onChanged: (val) {
//                               setState(() => _selectedRole = val);
//                               _loadEligibleSchemes();
//                             },
//                             validator:
//                                 (v) => v == null ? 'Please select role' : null,
//                           ),
//                           const SizedBox(height: 16),
//                           ElevatedButton.icon(
//                             onPressed: _saveProfile,
//                             icon: const Icon(Icons.save),
//                             label: const Text('Save Profile'),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.blueAccent,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               padding: const EdgeInsets.symmetric(
//                                 vertical: 14,
//                                 horizontal: 24,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             const Text(
//               'Suggested Schemes for You',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             FutureBuilder<List<Map<String, dynamic>>>(
//               future: _eligibleFuture,
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return const Padding(
//                     padding: EdgeInsets.all(20),
//                     child: CircularProgressIndicator(),
//                   );
//                 }
//                 if (snapshot.hasError) {
//                   return Text('Error: ${snapshot.error}');
//                 }
//                 final data = snapshot.data ?? [];
//                 if (data.isEmpty) {
//                   return const Padding(
//                     padding: EdgeInsets.all(8.0),
//                     child: Text('No schemes found'),
//                   );
//                 }
//                 return Column(
//                   children:
//                       data.map((s) => _buildSuggestedSchemeCard(s)).toList(),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
