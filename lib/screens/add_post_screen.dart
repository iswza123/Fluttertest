// // lib/screens/add_post_screen.dart
//
// import 'package:flutter/material.dart';
// // If you use 'dotted_border' package, import it here:
// // import 'package:dotted_border/dotted_border.dart';
//
// class AddPostScreen extends StatefulWidget {
//   const AddPostScreen({super.key});
//
//   @override
//   State<AddPostScreen> createState() => _AddPostScreenState();
// }
//
// class _AddPostScreenState extends State<AddPostScreen> {
//   // State to manage selected file and input
//   String? _selectedFileName;
//   String? _selectedCategory;
//
//   void _pickVideo() {
//     // TODO: Implement actual video picking using a package like image_picker
//     setState(() {
//       // Simulate file selection
//       _selectedFileName = "MyAwesomeVideo.mp4";
//     });
//     // In a real app, this is where you'd call ImagePicker().pickVideo(...)
//   }
//
//   // Dummy category list for the dropdown
//   final List<String> _categories = ['Technology', 'Education', 'Lifestyle', 'Travel'];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF0F0F0F),
//       appBar: AppBar(
//         title: const Text('Add Details'),
//         backgroundColor: Colors.transparent,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // 1. Upload Area
//             GestureDetector(
//               onTap: _pickVideo,
//               child: Container(
//                 height: 180,
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF1E1E1E),
//                   borderRadius: BorderRadius.circular(16),
//                   // Use Border.all to simulate the dotted look if DottedBorder package is not used
//                   border: Border.all(color: Colors.grey.shade700, style: BorderStyle.solid),
//                 ),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     if (_selectedFileName == null) ...[
//                       const Icon(Icons.video_library_outlined, color: Colors.white54, size: 40),
//                       const SizedBox(height: 12),
//                       const Text('Select a video from Gallery', style: TextStyle(color: Colors.white54)),
//                       const SizedBox(height: 12),
//                       TextButton(
//                           onPressed: _pickVideo,
//                           child: const Text("Browse Files", style: TextStyle(color: Colors.blue))
//                       )
//                     ] else ...[
//                       const Icon(Icons.check_circle, color: Colors.green, size: 40),
//                       const SizedBox(height: 10),
//                       Text(_selectedFileName!, style: const TextStyle(color: Colors.white)),
//                       TextButton(
//                           onPressed: _pickVideo,
//                           child: const Text("Change Video", style: TextStyle(color: Colors.red))
//                       )
//                     ]
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 24),
//
//             // 2. Description Input
//             const Text("Add Description", style: TextStyle(color: Colors.white70, fontSize: 14)),
//             const SizedBox(height: 8),
//             _buildCustomTextField('Describe your video...', maxLines: 4),
//
//             const SizedBox(height: 24),
//
//             // 3. Category Dropdown
//             const Text("Category", style: TextStyle(color: Colors.white70, fontSize: 14)),
//             const SizedBox(height: 8),
//             _buildCategoryDropdown(),
//
//             const SizedBox(height: 40),
//
//             // 4. Post Button
//             SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFFD32F2F),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                 ),
//                 onPressed: () {
//                   // TODO: Implement post upload logic
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(content: Text('Post attempt initiated!')),
//                   );
//                 },
//                 child: const Text('Post', style: TextStyle(color: Colors.white, fontSize: 16)),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Helper method for consistent TextField styling
//   Widget _buildCustomTextField(String hint, {int maxLines = 1}) {
//     return TextField(
//       maxLines: maxLines,
//       style: const TextStyle(color: Colors.white),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: TextStyle(color: Colors.grey.shade600),
//         filled: true,
//         fillColor: const Color(0xFF1E1E1E),
//         border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
//       ),
//     );
//   }
//
//   // Helper method for the styled Dropdown
//   Widget _buildCategoryDropdown() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: const Color(0xFF1E1E1E),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: DropdownButtonHideUnderline(
//         child: DropdownButton<String>(
//           value: _selectedCategory,
//           hint: Text(
//             'Select Category',
//             style: TextStyle(color: Colors.grey.shade600),
//           ),
//           isExpanded: true,
//           icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
//           style: const TextStyle(color: Colors.white, fontSize: 16),
//           dropdownColor: const Color(0xFF1E1E1E),
//           items: _categories.map((String value) {
//             return DropdownMenuItem<String>(
//               value: value,
//               child: Text(value),
//             );
//           }).toList(),
//           onChanged: (String? newValue) {
//             setState(() {
//               _selectedCategory = newValue;
//             });
//           },
//         ),
//       ),
//     );
//   }
// }

// lib/screens/add_post_screen.dart

// lib/screens/add_post_screen.dart

// lib/screens/add_post_screen.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../providers/post_provider.dart';

class AddPostScreen extends StatefulWidget {
  const AddPostScreen({super.key});

  @override
  State<AddPostScreen> createState() => _AddPostScreenState();
}

class _AddPostScreenState extends State<AddPostScreen> {
  final TextEditingController _descriptionController = TextEditingController();
  File? _selectedVideo;
  String? _selectedCategory;
  final List<String> _categories = ['Technology', 'Education', 'Lifestyle', 'Travel'];
  final ImagePicker _picker = ImagePicker();

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  // Function to open the gallery and pick a video file
  Future<void> _pickVideo() async {
    // Only allows picking from the gallery, not the camera
    final XFile? video = await _picker.pickVideo(source: ImageSource.gallery);

    if (video != null) {
      setState(() {
        _selectedVideo = File(video.path);
      });
      // Optional: Show a brief confirmation message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Video selected: ${video.name}')),
      );
    }
  }

  // Function to handle the final submission and call the upload API
  void _submitPost() async {
    // Basic validation check
    if (_selectedVideo == null || _descriptionController.text.isEmpty || _selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please complete all fields.')),
      );
      return;
    }

    // Call the provider's upload method
    final postProvider = Provider.of<PostProvider>(context, listen: false);

    bool success = await postProvider.uploadPost(
      videoFile: _selectedVideo!,
      description: _descriptionController.text,
      category: _selectedCategory!,
    );

    if (success) {
      // Reset state and navigate on success
      _descriptionController.clear();
      setState(() {
        _selectedVideo = null;
        _selectedCategory = null;
      });
      Navigator.pop(context); // Go back to the HomeScreen/Feed
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Post Uploaded Successfully!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Upload Failed. Please check the API URL in post_provider.dart.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Watch the loading state from the provider to show a spinner on the button
    final bool isLoading = Provider.of<PostProvider>(context).loading;

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: AppBar(
        title: const Text('Add Details'),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Upload Area (Tap to select video)
            GestureDetector(
              onTap: _pickVideo,
              child: Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondary,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade700, style: BorderStyle.solid),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (_selectedVideo == null) ...[
                      // State: No video selected
                      const Icon(Icons.video_library_outlined, color: Colors.white54, size: 40),
                      const SizedBox(height: 12),
                      const Text('Select a video from Gallery', style: TextStyle(color: Colors.white54)),
                      const SizedBox(height: 12),
                      TextButton(
                          onPressed: _pickVideo,
                          child: const Text("Browse Files", style: TextStyle(color: Colors.blue))
                      )
                    ] else ...[
                      // State: Video selected
                      const Icon(Icons.check_circle, color: Colors.green, size: 40),
                      const SizedBox(height: 10),
                      // Display the filename from the path
                      Text(
                          _selectedVideo!.path.split('/').last,
                          style: const TextStyle(color: Colors.white)
                      ),
                      TextButton(
                          onPressed: _pickVideo,
                          child: Text("Change Video", style: TextStyle(color: Theme.of(context).primaryColor))
                      )
                    ]
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // 2. Description Input
            const Text("Add Description", style: TextStyle(color: Colors.white70, fontSize: 14)),
            const SizedBox(height: 8),
            _buildCustomTextField('Describe your video...', maxLines: 4, controller: _descriptionController),

            const SizedBox(height: 24),

            // 3. Category Dropdown
            const Text("Category", style: TextStyle(color: Colors.white70, fontSize: 14)),
            const SizedBox(height: 8),
            _buildCategoryDropdown(context),

            const SizedBox(height: 40),

            // 4. Post Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                // Button is disabled if loading or if a video has not been selected
                onPressed: isLoading || _selectedVideo == null ? null : _submitPost,
                child: isLoading
                    ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3)
                )
                    : const Text('Post', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            )
          ],
        ),
      ),
    );
  }

  // Helper method for consistent TextField styling
  Widget _buildCustomTextField(String hint, {int maxLines = 1, TextEditingController? controller}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade600),
        filled: true,
        fillColor: Theme.of(context).colorScheme.secondary,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
    );
  }

  // Helper method for the styled Dropdown
  Widget _buildCategoryDropdown(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedCategory,
          hint: Text(
            'Select Category',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
          style: const TextStyle(color: Colors.white, fontSize: 16),
          dropdownColor: Theme.of(context).colorScheme.secondary,
          items: _categories.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              _selectedCategory = newValue;
            });
          },
        ),
      ),
    );
  }
}