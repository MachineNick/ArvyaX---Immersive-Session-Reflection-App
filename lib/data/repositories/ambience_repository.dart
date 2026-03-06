import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/ambience.dart';

class AmbienceRepository {
  Future<List<Ambience>> loadAmbiences() async {
    final jsonString = await rootBundle.loadString('assets/data/ambiences.json');
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((json) => Ambience.fromJson(json)).toList();
  }
}
