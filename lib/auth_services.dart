import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  final String baseUrl = "http://localhost:8000/api/auth";

  Future<Map<String, dynamic>> signup(String username, String email, String password) async {
  final response = await http.post(
    Uri.parse('$baseUrl/signup/'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'username': username,
      'email': email,
      'password': password,
    }),
  );

  // 🧪 DEBUG LOG HERE
  print('Signup Response: ${response.statusCode} ${response.body}');  

  try {
    var data = jsonDecode(response.body);
    if (response.statusCode == 201 && data is Map) {
      return {'success': true, 'message': data['message'] ?? 'Signup successful'};
    } else {
      return {'success': false, 'message': data['error'] ?? 'Signup failed'};
    }
  } catch (e) {
    return {'success': false, 'message': 'Signup error: $e'};
  }
}

  Future<bool> login(String username, String password) async {
  final response = await http.post(
    Uri.parse('$baseUrl/login/'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'username': username,
      'password': password,
    }),
  );

  print('Login Response Status: ${response.statusCode}');  // Log the status code
  print('Login Response Body: ${response.body}');  // Log the response body

  try {
    var data = jsonDecode(response.body);

    // Handle successful login
    if (response.statusCode == 200 && data is Map && data.containsKey('token')) {
      print("Token: ${data['token']}");
      return true;
    } 
    // Handle login failure (invalid credentials or other errors)
    else if (response.statusCode == 400 || response.statusCode == 401) {
      String errorMessage = data['error'] ?? 'Invalid credentials';
      print("Login failed: $errorMessage");
      return false;
    }
    // Handle unexpected server errors
    else if (response.statusCode >= 500) {
      print("Server error: Please try again later.");
      return false;
    }
    else {
      print("Unexpected error: $data");
      return false;
    }
  } catch (e) {
    print("Login error: $e");
    return false;
  }
}

  }

