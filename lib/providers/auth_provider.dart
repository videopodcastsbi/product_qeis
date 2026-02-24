import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  String? _token;
  bool _isLoading = false;

  final Map<String, Map<String, String>> _registeredUsers = {
    'admin@gmail.com': {'password': 'password', 'name': 'Administrator'},
  };

  User? get user => _user;
  String? get token => _token;
  bool get isAuthenticated => _user != null;
  bool get isLoading => _isLoading;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _user = null; // Clear current user to ensure strict new validation
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('https://online-shop-golang.vercel.app/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      print('Login Response: ${response.statusCode}');
      print('Login Body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _token = data['token'];
        final userData = data['user'] ?? data['data'] ?? data;

        _user = User(
          id: (userData['id'] ?? email).toString(),
          name:
              userData['name'] ?? (userData['email']?.split('@')[0] ?? 'User'),
          email: userData['email'] ?? email,
        );

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        // Fallback to mock for admin access if needed during development
        if (email == 'admin@gmail.com' && password == 'password') {
          _user = User(
            id: 'admin',
            name: 'Administrator',
            email: 'admin@gmail.com',
          );
          _isLoading = false;
          notifyListeners();
          return true;
        }

        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      print('Login Error: $e');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(
    String name,
    String email,
    String password,
    String confirmPassword,
  ) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('https://online-shop-golang.vercel.app/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'confirm_password': confirmPassword,
        }),
      );

      print('Register Response: ${response.statusCode}');
      print('Register Body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Assume success if status is 200/201
        final data = jsonDecode(response.body);
        _token = data['token'];

        // Some APIs return the user object in a 'data' field or directly
        final userData = data['user'] ?? data['data'] ?? data;

        _user = User(
          id: (userData['id'] ?? email).toString(),
          name: userData['name'] ?? name,
          email: userData['email'] ?? email,
        );

        // Optional: Save to mock database for login persistence if needed,
        // but ideally login should also use the API.
        _registeredUsers[email] = {'password': password, 'name': name};

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      print('Register Error: $e');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void logout() {
    _user = null;
    _token = null;
    notifyListeners();
  }
}
