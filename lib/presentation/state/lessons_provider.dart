import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ewan_mobile_app/data/dummy_data.dart';
import 'package:collection/collection.dart';
/// Dummy lessons
final dummyLessons = [
  {
    "id": 1,
    "subject": "رياضيات",
    "teacherName": "أحمد علي",
    "level": "المرحلة الابتدائية",
    "subjectClass": "الصف الخامس",
    "lessonType": "فردي",
    "studentCount": 2,
    "status": "جديد",
    "days": ["الاثنين", "الأربعاء"],
    "time_id": 1,
    "progress": 0.2,
    "price": 25.0,
  },
  {
    "id": 2,
    "subject": "كيمياء",
    "teacherName": "سارة محمد",
    "level": "المرحلة الثانوية",
    "subjectClass": "الصف الحادي عشر",
    "lessonType": "group",
    "studentCount": 5,
    "days": ["الثلاثاء", "الخميس"],
    "time_id": 1,
    "progress": 0.5,
    "price": 30.0,
  },
  {
    "id": 3,
    "subject": "فيزياء",
    "teacherName": "خالد محمود",
    "level": "المرحلة الثانوية",
    "subjectClass": "الصف الثاني عشر",
    "lessonType": "single",
    "studentCount": 1,
    "days": ["السبت"],
    "time_id": 2,
    "progress": 0.71,
    "price": 40.0,
  },
  {
    "id": 4,
    "subject": "فيزياء",
    "teacherName": "خالد محمود",
    "level": "المرحلة الثانوية",
    "subjectClass": "الصف الثاني عشر",
    "lessonType": "single",
    "studentCount": 1,
    "days": ["السبت"],
    "time_id": 3,
    "progress": 0.0,
    "price": 40.0,
  },
  {
    "id": 5,
    "subject": "فيزياء",
    "teacherName": "خالد محمود",
    "level": "المرحلة الثانوية",
    "subjectClass": "الصف الثاني عشر",
    "lessonType": "single",
    "studentCount": 1,
    "days": ["السبت"],
    "time_id": 1,
    "progress": 0.90,
    "price": 40.0,
  },
];

/// Dummy time slots
final dummyTimeSlots = [
  {
    "id": 1,
    "user_id": 1,
    "lesson_id": 1,
    "time": DateTime(0, 0, 0, 15, 30),
    "day": 1
  },
  {
    "id": 2,
    "user_id": 1,
    "lesson_id": 1,
    "time": DateTime(0, 0, 0, 17, 30),
    "day": 2
  },
  {
    "id": 3,
    "user_id": 1,
    "lesson_id": 1,
    "time": DateTime(0, 0, 0, 1, 0),
    "day": 1
  },
  {
    "id": 4,
    "user_id": 1,
    "lesson_id": 1,
    "time": DateTime(0, 0, 0, 21, 30),
    "day": 1
  },
  {
    "id": 5,
    "user_id": 1,
    "lesson_id": null,
    "time": DateTime(0, 0, 0, 22, 30),
    "day": 1
  },
];

final lessonProvider = Provider<LessonService>((ref) {
  return LessonService();
});

final selectedDayProvider = StateProvider<int>((ref) {
  try {
    // Default = today
    final today = DateTime.now().weekday;
    // map weekday → our id
    switch (today) {
      case 6:
        return 1; // Saturday
      case 7:
        return 2;
      case 1:
        return 3;
      case 2:
        return 4;
      case 3:
        return 5;
      case 4:
        return 6;
      case 5:
        return 7;
      default:
        return 1;
    }
  } catch (e) {
    print('Error in selectedDayProvider: $e');
    return 1; // Fallback to default
  }
});

class LessonService {
  final List<Map<String, dynamic>> lessons = dummyLessons;
  final List<Map<String, dynamic>> timeSlots = dummyTimeSlots;

  /// Get lessons for a given user and day
 List<Map<String, dynamic>> getLessonsByUserAndDay(int userId, int dayId) {
  final result = <Map<String, dynamic>>[];

  try {
    final matchingSlots = timeSlots.where((slot) {
      return slot['user_id'] == userId && slot['day'] == dayId;
    }).toList();

    for (var slot in matchingSlots) {
      try {
        final lesson = slot['lesson_id'] != null
            ? lessons.firstWhereOrNull((l) => l['id'] == slot['lesson_id'])
            : null;

        result.add({
          "time": slot['time'],
          "lesson": lesson, // null if no lesson
        });
      } catch (e) {
        print('Error processing slot $slot: $e');
        result.add({
          "time": slot['time'],
          "lesson": null, // fallback to empty slot
        });
      }
    }
  } catch (e) {
    print('Error in getLessonsByUserAndDay: $e');
  }

  return result;
}
}

/// Provider that returns lessons for the selected day (for user_id = 1)
final lessonsForSelectedDayProvider = Provider<List<Map<String, dynamic>>>((ref) {
  try {
    final selectedDay = ref.watch(selectedDayProvider);
    final service = ref.watch(lessonProvider);

    return service.getLessonsByUserAndDay(1, selectedDay);
  } catch (e) {
    print('Error in lessonsForSelectedDayProvider: $e');
    return [];
  }
});