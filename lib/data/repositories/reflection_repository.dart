import 'package:hive_flutter/hive_flutter.dart';
import '../models/reflection.dart';

class ReflectionRepository {
  static const String _boxName = 'reflections';

  Future<Box<Reflection>> _getBox() async {
    return await Hive.openBox<Reflection>(_boxName);
  }

  Future<void> saveReflection(Reflection reflection) async {
    final box = await _getBox();
    await box.put(reflection.id, reflection);
  }

  Future<List<Reflection>> getAllReflections() async {
    final box = await _getBox();
    return box.values.toList()..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }
}
