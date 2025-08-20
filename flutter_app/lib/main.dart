import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
// Import the model directly from your local package!
import 'package:api_client/api_client.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => const MaterialApp(home: RegisterScreen());
}

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  Future<void> _registerUser() async {
    // 1. Create the request object using our shared model
    final requestModel = RegisterRequest(
      email: 'pasindu@example.com',
      password: 'password123',
      name: 'Pasindu Dulanjana',
    );

    // 2. The backend server runs on localhost:8080 by default
    final url = Uri.parse('http://localhost:8080/auth/register');

    try {
      // 3. Make the API call
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestModel.toJson()), // Use the toJson method!
      );

      if (response.statusCode == 200) {
        print('Registration successful: ${response.body}');
      } else {
        print('Registration failed: ${response.statusCode}');
      }
    } catch (e) {
      print('An error occurred: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Center(
        child: ElevatedButton(
          onPressed: _registerUser,
          child: const Text('Register Me!'),
        ),
      ),
    );
  }
}