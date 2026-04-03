import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {

  // 🔥 UPDATED IP
  static const baseUrl = "http://10.19.84.100:5000";

  // 🔐 LOGIN
  static Future login(String username, String password) async {
    try {
      var res = await http.post(
        Uri.parse("$baseUrl/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": username,
          "password": password,
        }),
      );
      return jsonDecode(res.body);
    } catch (e) {
      return {"error": "Server unreachable. Check WiFi."};
    }
  }

  // 📝 REGISTER
  static Future register(String username, String password) async {
    try {
      var res = await http.post(
        Uri.parse("$baseUrl/register"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": username,
          "password": password,
        }),
      );
      return jsonDecode(res.body);
    } catch (e) {
      return {"error": "Server unreachable. Check WiFi."};
    }
  }

  // 🔐 CHANGE PASSWORD
  static Future changePassword(String username, String password) async {
    try {
      var res = await http.put(
        Uri.parse("$baseUrl/change_password"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": username,
          "password": password,
        }),
      );
      return jsonDecode(res.body);
    } catch (e) {
      return {"error": "Password update failed"};
    }
  }

  // 🤖 PREDICT
  static Future predictImage(File image, String username) async {
    try {
      var request = http.MultipartRequest(
        "POST",
        Uri.parse("$baseUrl/predict"),
      );

      request.fields["username"] = username;

      request.files.add(
        await http.MultipartFile.fromPath("image", image.path),
      );

      var response = await request.send();
      var res = await http.Response.fromStream(response);

      return jsonDecode(res.body);
    } catch (e) {
      return {"error": "Prediction failed"};
    }
  }

  // 📜 HISTORY
  static Future<List> getHistory() async {
    try {
      var res = await http.get(Uri.parse("$baseUrl/history"));
      return jsonDecode(res.body);
    } catch (e) {
      return [];
    }
  }

  // 👥 USERS
  static Future<List> getUsers() async {
    try {
      var res = await http.get(Uri.parse("$baseUrl/admin/users"));
      return jsonDecode(res.body);
    } catch (e) {
      return [];
    }
  }

  static Future deleteUser(String username) async {
    try {
      var res = await http.delete(
        Uri.parse("$baseUrl/admin/delete_user"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"username": username}),
      );
      return jsonDecode(res.body);
    } catch (e) {
      return {"error": "Delete failed"};
    }
  }

  static Future promoteUser(String username) async {
    try {
      var res = await http.put(
        Uri.parse("$baseUrl/admin/promote_user"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"username": username}),
      );
      return jsonDecode(res.body);
    } catch (e) {
      return {"error": "Promote failed"};
    }
  }

  static Future demoteUser(String username) async {
    try {
      var res = await http.put(
        Uri.parse("$baseUrl/admin/demote_user"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"username": username}),
      );
      return jsonDecode(res.body);
    } catch (e) {
      return {"error": "Demote failed"};
    }
  }

  // 📊 ADMIN HISTORY
  static Future<List> getAdminHistory() async {
    try {
      var res = await http.get(Uri.parse("$baseUrl/admin/history"));
      return jsonDecode(res.body);
    } catch (e) {
      return [];
    }
  }

  // 🦠 DISEASES
  static Future<List> getDiseases() async {
    try {
      var res = await http.get(Uri.parse("$baseUrl/admin/diseases"));
      return jsonDecode(res.body);
    } catch (e) {
      return [];
    }
  }

  static Future updateDisease(Map data) async {
    try {
      var res = await http.put(
        Uri.parse("$baseUrl/admin/update_disease"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(data),
      );
      return jsonDecode(res.body);
    } catch (e) {
      return {"error": "Update failed"};
    }
  }
}