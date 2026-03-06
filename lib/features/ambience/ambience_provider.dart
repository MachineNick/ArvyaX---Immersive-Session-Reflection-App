import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/ambience.dart';
import '../../data/repositories/ambience_repository.dart';

final ambienceRepositoryProvider = Provider((ref) => AmbienceRepository());

final ambiencesProvider = FutureProvider<List<Ambience>>((ref) async {
  final repository = ref.read(ambienceRepositoryProvider);
  return await repository.loadAmbiences();
});

final searchQueryProvider = StateProvider<String>((ref) => '');
final selectedTagProvider = StateProvider<String?>((ref) => null);

final filteredAmbiencesProvider = Provider<AsyncValue<List<Ambience>>>((ref) {
  final ambiencesAsync = ref.watch(ambiencesProvider);
  final searchQuery = ref.watch(searchQueryProvider).toLowerCase();
  final selectedTag = ref.watch(selectedTagProvider);

  return ambiencesAsync.whenData((ambiences) {
    var filtered = ambiences;
    
    if (searchQuery.isNotEmpty) {
      filtered = filtered.where((a) => 
        a.title.toLowerCase().contains(searchQuery) ||
        a.description.toLowerCase().contains(searchQuery)
      ).toList();
    }
    
    if (selectedTag != null) {
      filtered = filtered.where((a) => a.tag == selectedTag).toList();
    }
    
    return filtered;
  });
});
