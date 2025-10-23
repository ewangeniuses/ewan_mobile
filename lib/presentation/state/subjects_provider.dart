import 'package:ewan_mobile_app/data/models/subject_model.dart';
import 'package:ewan_mobile_app/data/repositories/subjects_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final subjectRepositoryProvider = Provider((ref) => SubjectsRepository());

class SubjectsNotifier extends AsyncNotifier<List<SubjectModel>> {
  @override
  Future<List<SubjectModel>> build() async {
    final repo = ref.read(subjectRepositoryProvider);
    return await repo.getSubjects();
  }

  Future<void> updateSubject() async {
    final repo = ref.read(subjectRepositoryProvider);
    if (state.value == null) return;
    final subjects = state.value!.map((s) => s.id).toList();
    await repo.updateSubject(subjects);
    // refresh list
    state = const AsyncLoading();
    // state = AsyncData(await repo.getSubjects());
  }
}

final subjectsProvider =
    AsyncNotifierProvider<SubjectsNotifier, List<SubjectModel>>(() {
  return SubjectsNotifier();
});
