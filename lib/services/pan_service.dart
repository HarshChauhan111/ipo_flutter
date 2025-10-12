import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/pan_model.dart';

class PANService {
  final _storage = const FlutterSecureStorage();
  final String _key = 'pans';

  Future<List<PAN>> getPANs() async {
    final data = await _storage.read(key: _key);
    if (data == null) return [];
    
    List<dynamic> jsonList = json.decode(data);
    return jsonList.map((json) => PAN.fromJson(json)).toList();
  }

  Future<void> addPAN(String panNumber) async {
    final pans = await getPANs();
    final newPan = PAN(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      number: panNumber,
    );
    
    pans.add(newPan);
    await _storage.write(key: _key, value: json.encode(pans.map((p) => p.toJson()).toList()));
  }

  Future<void> deletePAN(String id) async {
    final pans = await getPANs();
    pans.removeWhere((pan) => pan.id == id);
    await _storage.write(key: _key, value: json.encode(pans.map((p) => p.toJson()).toList()));
  }
}