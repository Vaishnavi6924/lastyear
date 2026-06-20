import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class DocumentApplyPage extends StatefulWidget {
  const DocumentApplyPage({super.key});

  @override
  State<DocumentApplyPage> createState() => _DocumentApplyPageState();
}

class _DocumentApplyPageState extends State<DocumentApplyPage> {
  // Video controllers
  final Map<String, VideoPlayerController> _videoControllers = {};

  // Example document list
  final List<Map<String, dynamic>> documents = [
    {
      'name': 'Domicile Certificate',
      'description': 'Domicile certificate is required to prove your residential status for various purposes like education, government jobs, etc.',
      'steps': [
        'Step 1: Visit the official state government portal.',
        'Step 2: Login/Register with your credentials.',
        'Step 3: Fill in the application form for Domicile Certificate.',
        'Step 4: Upload required documents (ID proof, address proof).',
        'Step 5: Submit the application and take a printout or note the reference number.',
      ],
      'videoUrl': 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4'
    },
    {
      'name': 'Income Certificate',
      'description': 'Income certificate is needed for scholarships, financial aid, or government schemes eligibility.',
      'steps': [
        'Step 1: Go to the official revenue department portal of your state.',
        'Step 2: Select the Income Certificate application form.',
        'Step 3: Enter your personal details accurately.',
        'Step 4: Upload documents like Aadhaar, PAN, etc.',
        'Step 5: Submit the form and note the reference ID for tracking.',
      ],
      'videoUrl': 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4'
    },
    // Add more documents as needed
  ];

  @override
  void initState() {
    super.initState();
    for (var doc in documents) {
      final controller = VideoPlayerController.network(doc['videoUrl'])
        ..initialize().then((_) {
          setState(() {});
        });
      _videoControllers[doc['name']] = controller;
    }
  }

  @override
  void dispose() {
    for (var controller in _videoControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Apply for Documents'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: documents.length,
        itemBuilder: (context, index) {
          final doc = documents[index];
          final controller = _videoControllers[doc['name']]!;

          return Card(
            elevation: 5,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Document Name
                  Text(
                    doc['name'],
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Description
                  Text(
                    doc['description'],
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 12),

                  // Steps
                  ExpansionTile(
                    title: const Text(
                      'Step-by-Step Guide',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    children: [
                      for (var step in doc['steps'])
                        ListTile(
                          leading: const Icon(Icons.arrow_right, color: Colors.blueAccent),
                          title: Text(step),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Video Tutorial
                  controller.value.isInitialized
                      ? AspectRatio(
                          aspectRatio: controller.value.aspectRatio,
                          child: Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              VideoPlayer(controller),
                              _ControlsOverlay(controller: controller),
                              VideoProgressIndicator(controller, allowScrubbing: true),
                            ],
                          ),
                        )
                      : const Center(child: CircularProgressIndicator()),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Custom Video Player Overlay Controls
class _ControlsOverlay extends StatelessWidget {
  const _ControlsOverlay({required this.controller});

  final VideoPlayerController controller;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        controller.value.isPlaying ? controller.pause() : controller.play();
      },
      child: Stack(
        children: [
          AnimatedOpacity(
            opacity: controller.value.isPlaying ? 0.0 : 1.0,
            duration: const Duration(milliseconds: 300),
            child: const Center(
              child: Icon(Icons.play_circle_outline, size: 64, color: Colors.white70),
            ),
          ),
        ],
      ),
    );
  }
}
