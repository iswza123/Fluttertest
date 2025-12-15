// lib/providers/post_provider.dart

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PostProvider extends ChangeNotifier {
  List posts = [];
  bool loading = false;

  Future<void> fetchPosts() async {
    if (posts.isNotEmpty) return;
    loading = true;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      );

      if (response.statusCode == 200) {
        posts = json.decode(response.body).take(5).toList();
      }
    } catch (e) {
      print('Error fetching posts: $e');
    }

    loading = false;
    notifyListeners();
  }

  Future<bool> uploadPost({
    required File videoFile,
    required String description,
    required String category,
  }) async {
    final url = Uri.parse('YOUR_BACKEND_UPLOAD_ENDPOINT_HERE');

    try {
      loading = true;
      notifyListeners();

      var request = http.MultipartRequest('POST', url);

      request.fields['description'] = description;
      request.fields['category'] = category;
      request.fields['userId'] = '1';

      request.files.add(
        await http.MultipartFile.fromPath(
          'video',
          videoFile.path,
        ),
      );

      var response = await request.send();

      if (response.statusCode == 200 || response.statusCode == 201) {
        loading = false;
        notifyListeners();
        return true;
      } else {
        final errorBody = await http.Response.fromStream(response);
        print("Upload failed: ${response.statusCode}, Body: ${errorBody.body}");
        throw Exception('Failed to upload post.');
      }
    } catch (e) {
      print('Error during upload: $e');
      loading = false;
      notifyListeners();
      return false;
    }
  }
}