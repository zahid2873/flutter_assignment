import 'dart:convert';
import 'package:flutter_assignment/presentation/home/model/product.dart';
import 'package:flutter_assignment/presentation/login/model/user.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const _base = 'https://fakestoreapi.com';

  // POST /auth/login
  // body: { username, password }
  // response: { token }
  Future<String> login(String username, String password) async {
    getProducts();
    final res = await http.post(
      Uri.parse('$_base/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );
    if (res.statusCode == 200) {
      return jsonDecode(res.body)['token'] as String;
    }
    throw Exception('Login failed');
  }

  // GET /users/:id
  // response: { id, username, email, password }
  Future<User> getUser(int id) async {
    final res = await http.get(Uri.parse('$_base/users/$id'));
    if (res.statusCode == 200) {
      return User.fromJson(jsonDecode(res.body));
    }
    throw Exception('Failed to load user');
  }

  Future<List<Product>> getProducts({String? category}) async {
    final url = category != null
        ? '$_base/products/category/$category'
        : '$_base/products';
    final res = await http.get(Uri.parse(url));
    if (res.statusCode == 200) {
      return (jsonDecode(res.body) as List)
          .map((e) => Product.fromJson(e))
          .toList();
    }
    throw Exception('Failed to load products');
  }
}
