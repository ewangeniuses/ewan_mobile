import 'package:ewan_mobile_app/data/models/TeacherModel.dart';
import 'package:ewan_mobile_app/data/models/subject_model.dart';
import 'package:ewan_mobile_app/data/repositories/subjects_repository.dart';
import 'package:ewan_mobile_app/data/repositories/teachers_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';



final teachersRepositoryProvider = Provider((ref) => TeachersRepository());

final teachersProvider = FutureProvider<List<TeacherModel>>((ref) async {
  final repo = ref.watch(teachersRepositoryProvider);
  return repo.getTeachers();
});