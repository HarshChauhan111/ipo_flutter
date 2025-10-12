import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import '../models/ipo_model.dart';

class IPOService {
  String get baseUrl {
    final url = dotenv.env['API_BASE_URL'];
    if (url == null || url.isEmpty) {
      throw Exception('API_BASE_URL not found in environment variables');
    }
    return url;
  }

  Future<List<IPOModel>> fetchIPOs(String tab) async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      print("🔹 Raw API data: $data");

      // ✅ Normalize tab name
      String apiType = "";
      final cleanTab = tab.toLowerCase();

      if (cleanTab.contains("upcoming")) {
        apiType = "upcoming";
      } else if (cleanTab.contains("ongoing")) {
        apiType = "ongoing";
      } else if (cleanTab.contains("allotted")) {
        apiType = "allotted"; // API spelling
      }

      

      final ipos = data
          .map((json) => IPOModel.fromJson(json))
          .where((ipo) => ipo.type.toLowerCase() == apiType)
          .toList();


      return ipos;
    } else {
      throw Exception("Failed to load IPOs (status: ${response.statusCode})");
    }
  }
}


