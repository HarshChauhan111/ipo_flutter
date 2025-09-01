import 'dart:async';
import '../models/ipo_model.dart';

class IPOService {
  Future<List<IPOModel>> fetchIPOs(String type) async {
    await Future.delayed(const Duration(seconds: 0)); // simulate API delay

    // Dummy JSON data
    final List<Map<String, dynamic>> response = List.generate(
      5,
          (i) => {
        "name": "$type IPO ${i + 1}",
        "details": "Details for $type IPO ${i + 1}"
      },
    );

    return response.map((json) => IPOModel.fromJson(json)).toList();
  }
}
