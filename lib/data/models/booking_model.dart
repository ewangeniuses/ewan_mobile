

class BookingModel {
  final int id;
  final int teacherId;
  final int timeSlotId;
  final int lessonType;
  

  BookingModel({
    required this.id,
    required this.teacherId,
    required this.timeSlotId,
    required this.lessonType,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'],
      teacherId: json['teacher_id'],
      timeSlotId: json['time_slot_id'],
      lessonType: json['lesson_type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'teacher_id': teacherId,
      'time_slot_id': timeSlotId,
      'lesson_type': lessonType,
    };
  }


   
}