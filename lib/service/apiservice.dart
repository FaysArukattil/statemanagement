import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/rendering.dart';
import 'package:statemanagement/models/productsall/productsall.dart';
import 'package:statemanagement/models/user.dart';

class Apiservice {
  final String baseUrl = "https://freeapi.luminartechnohub.com";

  User user = User();
  Future<User?> login({required String email, required String password}) async {
    Uri url = Uri.parse("$baseUrl/login");
    var headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
    };
    var body = jsonEncode({"email": email, "password": password});

    try {
      var response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        debugPrint("Login successful: ${response.body}");
        var json = jsonDecode(response.body);
        var user = User.fromJson(json);
        return user;
      } else {
        debugPrint("Login failed with status: ${response.statusCode}");

        return null;
      }
    } catch (e) {
      debugPrint("Error: $e");
    }
    return null;
  }

  Future<List<Data>?> getproductsAll(String token) async {
    Uri url = Uri.parse("$baseUrl/products-all/");

    var headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
    try {
      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        var alldata = Productsall.fromJson(json);
        return alldata.data;
      }
    } catch (e) {
      debugPrint("$e");
    }
    return null;
  }
}
