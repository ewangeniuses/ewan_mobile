// models/day_availability.dart
class TimeSlot {
  final int id;
  final int user_id;
  final int lesson_id;
  final DateTime time; // 0-23
  final int day;
  TimeSlot(this.id,this.time, this.user_id,this.lesson_id,this.day);




factory TimeSlot.fromJson(Map<String, dynamic> json) {
  return TimeSlot(
    json['id'],
    DateTime.parse(json['time']),
    json['user_id'],
    json['lesson_id'],
    json['day']
    );
}

Map<String, dynamic> toJson() {
  return {
    'id' : id,
    'time': time.toIso8601String(),
    'user_id' : user_id,
    'lesson_id' : lesson_id,
    'day' : day
  };
}
}