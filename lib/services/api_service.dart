import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart' show kIsWeb;

/// 🔧 Konfigurasi Base URL
/// - Web/Desktop → http://127.0.0.1:8000/api
/// - Emulator Android → http://10.0.2.2:8000/api
/// - Genymotion → http://10.0.3.2:8000/api
/// - HP asli → http://192.168.xx.xx:8000/api (IP laptop)

class ApiService {
  //Auto-detect platform
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://127.0.0.1:8000/api'; // Web/Desktop - Laravel
    } else {
      return 'http://10.0.2.2:8000/api'; // Android Emulator - Laravel
    }
  }

  ///Register
  static Future<Map<String, dynamic>> register(
    String name,
    String username,
    String email,
    String password,
  ) async {
    final url = Uri.parse('$baseUrl/register');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'username': username,
          'email': email,
          'password': password,
        }),
      );
      if (response.statusCode == 201 || response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        final msg = jsonDecode(response.body);
        throw Exception(msg['message'] ?? 'Registration failed');
      }
    } catch (e) {
      throw Exception('Registration error: $e');
    }
  }

  ///Login
  static Future<Map<String, dynamic>> login(
    String username,
    String password,
  ) async {
    final url = Uri.parse('$baseUrl/login');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        final msg = jsonDecode(response.body);
        throw Exception(msg['message'] ?? 'Login failed');
      }
    } catch (e) {
      throw Exception('Login error: $e');
    }
  }

  /// Get user info
  static Future<Map<String, dynamic>> getUserInfo(String token) async {
    final url = Uri.parse('$baseUrl/me');
    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to get user info');
      }
    } catch (e) {
      throw Exception('Error getting user info: $e');
    }
  }

  ///Logout
  static Future<void> logout(String token) async {
    final url = Uri.parse('$baseUrl/logout');
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode != 200) {
        throw Exception('Failed to logout');
      }
    } catch (e) {
      throw Exception('Error logging out : $e');
    }
  }

  /// Get All Products
  static Future<List<dynamic>> getProducts(String token) async {
    final url = Uri.parse('$baseUrl/products');
    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else if (response.statusCode == 401) {
        throw Exception('Unauthorized: Token missing or invalid');
      } else {
        final msg = jsonDecode(response.body);
        throw Exception(msg['message'] ?? 'Failed to load products');
      }
    } catch (e) {
      throw Exception('Error fetching products: $e');
    }
  }

  /// Add Porducts
  static Future<Map<String, dynamic>> addProduct(
    String token,
    Map<String, dynamic> productData,
  ) async {
    final url = Uri.parse('$baseUrl/products');
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(productData),
      );
      if (response.statusCode == 201 || response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        final msg = jsonDecode(response.body);
        throw Exception(msg['message'] ?? 'Failed to add product');
      }
    } catch (e) {
      throw Exception('Error adding product: $e');
    }
  }

  /// Update products
  static Future<Map<String, dynamic>> updateProduct(
    String token,
    int id,
    Map<String, dynamic> updatedData,
  ) async {
    final url = Uri.parse('$baseUrl/products/$id');
    try {
      final response = await http.put(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(updatedData),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        final msg = jsonDecode(response.body);
        throw Exception(msg['message'] ?? 'Failed to update product');
      }
    } catch (e) {
      throw Exception('Error updating product: $e');
    }
  }

  /// delete product
  static Future<void> deleteProduct(String token, int id) async {
    final url = Uri.parse('$baseUrl/products/$id');
    try {
      final response = await http.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode != 200) {
        final msg = jsonDecode(response.body);
        throw Exception(msg['message'] ?? 'Failed to delete product');
      }
    } catch (e) {
      throw Exception('Error deleting product: $e');
    }
  }
}
