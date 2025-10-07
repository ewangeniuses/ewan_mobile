import 'package:ewan_mobile_app/data/models/subject_model.dart';
import 'package:ewan_mobile_app/data/repositories/subjects_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';



final subjectRepositoryProvider = Provider((ref) => SubjectsRepository());

final subjectsProvider = FutureProvider<List<SubjectModel>>((ref) async {
  final repo = ref.watch(subjectRepositoryProvider);
  return repo.getSubjects();
});