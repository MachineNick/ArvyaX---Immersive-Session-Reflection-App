import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/reflection.dart';
import '../../data/repositories/reflection_repository.dart';

final reflectionRepositoryProvider = Provider((ref) => ReflectionRepository());

final reflectionsProvider = StreamProvider<List<Reflection>>((ref) async* {
  final repository = ref.read(reflectionRepositoryProvider);
  yield await repository.getAllReflections();
});

final saveReflectionProvider = FutureProvider.family<void, Reflection>((ref, reflection) async {
  final repository = ref.read(reflectionRepositoryProvider);
  await repository.saveReflection(reflection);
});
