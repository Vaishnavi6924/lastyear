


// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';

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
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               // Profile Photo
//               GestureDetector(
//                 onTap: _pickImage,
//                 child: CircleAvatar(
//                   radius: 60,
//                   backgroundColor: Colors.grey.shade300,
//                   backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null,
//                   child: _profileImage == null
//                       ? const Icon(Icons.camera_alt, size: 50, color: Colors.white70)
//                       : null,
//                 ),
//               ),
//               const SizedBox(height: 20),

//               // Name
//               TextFormField(
//                 controller: _nameController,
//                 decoration: const InputDecoration(
//                   labelText: 'Full Name',
//                   border: OutlineInputBorder(),
//                   prefixIcon: Icon(Icons.person),
//                 ),
//                 validator: (value) => value!.isEmpty ? 'Please enter your name' : null,
//               ),
//               const SizedBox(height: 16),

//               // Category
//               TextFormField(
//                 controller: _categoryController,
//                 decoration: const InputDecoration(
//                   labelText: 'Category (General/OBC/SC/ST)',
//                   border: OutlineInputBorder(),
//                   prefixIcon: Icon(Icons.category),
//                 ),
//                 validator: (value) => value!.isEmpty ? 'Please enter category' : null,
//               ),
//               const SizedBox(height: 16),

//               // Mobile
//               TextFormField(
//                 controller: _mobileController,
//                 keyboardType: TextInputType.phone,
//                 decoration: const InputDecoration(
//                   labelText: 'Mobile Number',
//                   border: OutlineInputBorder(),
//                   prefixIcon: Icon(Icons.phone),
//                 ),
//                 validator: (value) {
//                   if (value!.isEmpty) return 'Please enter mobile number';
//                   if (value.length != 10) return 'Enter a valid 10-digit number';
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 16),

//               // Aadhaar
//               TextFormField(
//                 controller: _aadhaarController,
//                 keyboardType: TextInputType.number,
//                 decoration: const InputDecoration(
//                   labelText: 'Aadhaar Number',
//                   border: OutlineInputBorder(),
//                   prefixIcon: Icon(Icons.credit_card),
//                 ),
//                 validator: (value) {
//                   if (value!.isEmpty) return 'Please enter Aadhaar number';
//                   if (value.length != 12) return 'Enter a valid 12-digit Aadhaar';
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 16),

//               // PAN
//               TextFormField(
//                 controller: _panController,
//                 decoration: const InputDecoration(
//                   labelText: 'PAN Card Number',
//                   border: OutlineInputBorder(),
//                   prefixIcon: Icon(Icons.credit_card),
//                 ),
//                 validator: (value) {
//                   if (value!.isEmpty) return 'Please enter PAN';
//                   if (value.length != 10) return 'Enter a valid 10-character PAN';
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 30),

//               // Save Button
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton.icon(
//                   onPressed: _saveProfile,
//                   icon: const Icon(Icons.save),
//                   label: const Text('Save Profile'),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blueAccent,
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12)),
//                   ),
//                 ),
//               ),
//             ],
//           ),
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

class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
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

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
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
      print("Error loading profile: $e");
    }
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
          // profileImage: Add later if uploading to Firebase Storage
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile saved successfully!')),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error saving profile: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Profile', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  // Profile Photo
                  GestureDetector(
                    onTap: _pickImage,
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.grey.shade300,
                      backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null,
                      child: _profileImage == null
                          ? const Icon(Icons.camera_alt, size: 50, color: Colors.white70)
                          : null,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Name
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) => value!.isEmpty ? 'Please enter your name' : null,
                  ),
                  const SizedBox(height: 16),

                  // Category
                  TextFormField(
                    controller: _categoryController,
                    decoration: const InputDecoration(
                      labelText: 'Category (General/OBC/SC/ST)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.category),
                    ),
                    validator: (value) => value!.isEmpty ? 'Please enter category' : null,
                  ),
                  const SizedBox(height: 16),

                  // User Role
                  DropdownButtonFormField<String>(
                    value: _selectedRole,
                    decoration: const InputDecoration(
                      labelText: 'User Role',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                    items: userRoles.map((role) {
                      return DropdownMenuItem<String>(
                        value: role,
                        child: Text(role),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedRole = value;
                      });
                    },
                    validator: (value) => value == null || value.isEmpty ? 'Please select role' : null,
                  ),
                  const SizedBox(height: 16),

                  // Mobile
                  TextFormField(
                    controller: _mobileController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Mobile Number',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.phone),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) return 'Please enter mobile number';
                      if (value.length != 10) return 'Enter a valid 10-digit number';
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Aadhaar
                  TextFormField(
                    controller: _aadhaarController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Aadhaar Number',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.credit_card),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) return 'Please enter Aadhaar number';
                      if (value.length != 12) return 'Enter a valid 12-digit Aadhaar';
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // PAN
                  TextFormField(
                    controller: _panController,
                    decoration: const InputDecoration(
                      labelText: 'PAN Card Number',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.credit_card),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) return 'Please enter PAN';
                      if (value.length != 10) return 'Enter a valid 10-character PAN';
                      return null;
                    },
                  ),
                  const SizedBox(height: 30),

                  // Save Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _saveProfile,
                      icon: const Icon(Icons.save),
                      label: const Text('Save Profile'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // 🔹 Suggested Schemes Section
            Text(
              'Suggested Schemes for You',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue.shade800),
            ),
            const SizedBox(height: 10),

            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('schemes')
                  .where('eligibleRoles', arrayContains: _selectedRole ?? '')
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Text('Loading schemes...');
                }
                final schemes = snapshot.data!.docs;
                if (schemes.isEmpty) {
                  return const Text('No schemes available for your profile.');
                }
                return Column(
                  children: schemes.map((doc) {
                    final scheme = doc.data() as Map<String, dynamic>;
                    return Card(
                      color: Colors.blue.shade50,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ListTile(
                        title: Text(scheme['name'] ?? ''),
                        subtitle: Text(scheme['description'] ?? ''),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          // Optionally navigate to scheme details page
                        },
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
