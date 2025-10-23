class AvailableTimeSlot {
  final int id;
  final String time;

  AvailableTimeSlot({
    required this.id,
    required this.time,
  });

  factory AvailableTimeSlot.fromJson(Map<String, dynamic> json) {
    return AvailableTimeSlot(
      id: json['id'] ?? 0,
      time: json['time'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'time': time,
    };
  }
}

class AvailableDay {
  final int id;
  final String day;
  final List<AvailableTimeSlot> times;

  AvailableDay({
    required this.id,
    required this.day,
    required this.times,
  });

  factory AvailableDay.fromJson(Map<String, dynamic> json) {
    return AvailableDay(
      id: json['id'] ?? 0,
      day: json['day'] ?? "",
      times: (json['times'] as List?)
              ?.map((t) => AvailableTimeSlot.fromJson(t))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'day': day,
      'times': times.map((t) => t.toJson()).toList(),
    };
  }
}

class TeacherLevel {
  final int id;
  final int teacherId;
  final String title;

  TeacherLevel({
    required this.id,
    required this.teacherId,
    required this.title,
  });

  factory TeacherLevel.fromJson(Map<String, dynamic> json) {
    return TeacherLevel(
      id: json['id'] ?? 0,
      teacherId: json['teacher_id'] ?? 0,
      title: json['title'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'teacher_id': teacherId,
      'title': title,
    };
  }
}

class TeacherClass {
  final int id;
  final int teacherId;
  final String title;
  final int levelId;

  TeacherClass({
    required this.id,
    required this.teacherId,
    required this.title,
    required this.levelId,
  });

  factory TeacherClass.fromJson(Map<String, dynamic> json) {
    return TeacherClass(
      id: json['id'] ?? 0,
      teacherId: json['teacher_id'] ?? 0,
      title: json['title'] ?? "",
      levelId: json['level_id'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'teacher_id': teacherId,
      'title': title,
      'level_id': levelId,
    };
  }
}

class TeacherSubject {
  final int id;
  final int teacherId;
  final String title;
  final int classId;
  final int categoryId;
  final String? classTitle;
  final String? classLevelTitle;
  final String? classLevelId;
  final double? hourlyRate;
  final String? proficiency;

  TeacherSubject({
    required this.id,
    required this.teacherId,
    required this.title,
    required this.classId,
    required this.categoryId,
    required this.classTitle,
    required this.classLevelTitle,
    required this.classLevelId,
    this.hourlyRate,
    this.proficiency,
  });

  factory TeacherSubject.fromJson(Map<String, dynamic> json) {
    return TeacherSubject(
      id: json['id'] ?? 0,
      teacherId: json['teacher_id'] ?? 0,
      title: json['title'] ?? "",
      classId: json['class_id'] ?? 0,
      categoryId: json['category_id'] ?? 0,
      hourlyRate: json['hourly_rate'] != null 
          ? (json['hourly_rate'] as num).toDouble() 
          : null,
      proficiency: json['proficiency'],
      classTitle: json['class_title'],
      classLevelTitle: json['class_level_title'],
      classLevelId: json['class_level_id']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'teacher_id': teacherId,
      'title': title,
      'class_id': classId,
      'category_id': categoryId,
      'hourly_rate': hourlyRate,
      'proficiency': proficiency,
      'class_title': classTitle,
      'class_level_title': classLevelTitle,
      'class_level_id': classLevelId,
      
    };
  }
}

class Review {
  final int id;
  final String studentName;
  final double rating;
  final String comment;
  final String date;

  Review({
    required this.id,
    required this.studentName,
    required this.rating,
    required this.comment,
    required this.date,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'] ?? 0,
      studentName: json['student_name'] ?? "",
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      comment: json['comment'] ?? "",
      date: json['date'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_name': studentName,
      'rating': rating,
      'comment': comment,
      'date': date,
    };
  }
}



class TeacherModel {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String phoneNumber;
  final String? emailVerifiedAt;
  final int roleId;
  final String gender;
  final String nationality;
  final String? verificationCode;
  final String? socialProvider;
  final String? socialProviderId;
  final int isActive;
  final String? profileImage;
  final List<Review> reviews;
  final double rating;
  final String bio;
  final int totalStudents;
  final bool verified;
  final String service;
  final List<AvailableDay> availableTimes;
  final bool teachIndividual;
  final double? individualHourPrice;
  final bool teachGroup;
  final double? groupHourPrice;
  final int? maxGroupSize;
  final int? minGroupSize;
  final List<TeacherLevel> teacherLevels;
  final List<TeacherClass> teacherClasses;
  final List<TeacherSubject> teacherSubjects;

  TeacherModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
    this.emailVerifiedAt,
    required this.roleId,
    required this.gender,
    required this.nationality,
    this.verificationCode,
    this.socialProvider,
    this.socialProviderId,
    required this.isActive,
    this.profileImage,
    required this.reviews,
    required this.rating,
    required this.bio,
    required this.totalStudents,
    required this.verified,
    required this.service,
    required this.availableTimes,
    required this.teachIndividual,
    this.individualHourPrice,
    required this.teachGroup,
    this.groupHourPrice,
    this.maxGroupSize,
    this.minGroupSize,
    required this.teacherLevels,
    required this.teacherClasses,
    required this.teacherSubjects,
  });

  // Helper getter for full name
  String get fullName => "$firstName $lastName";

  factory TeacherModel.fromJson(Map<String, dynamic> json) {
    return TeacherModel(
      id: json['id'] ?? 0,
      firstName: json['first_name'] ?? "",
      lastName: json['last_name'] ?? "",
      email: json['email'] ?? "",
      phoneNumber: json['phone_number'] ?? "",
      emailVerifiedAt: json['email_verified_at'],
      roleId: json['role_id'] ?? 0,
      gender: json['gender'] ?? "",
      nationality: json['nationality'] ?? "",
      verificationCode: json['verification_code'],
      socialProvider: json['social_provider'],
      socialProviderId: json['social_provider_id'],
      isActive: json['is_active'] ?? 0,
      profileImage: json['profile_image'],
      reviews: (json['reviews'] as List?)
              ?.map((r) => Review.fromJson(r))
              .toList() ??
          [],
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      bio: json['bio'] ?? "",
      totalStudents: json['total_students'] ?? 0,
      verified: json['verified'] ?? false,
      service: json['service'] ?? "",
      availableTimes: (json['available_times'] as List?)
              ?.map((d) => AvailableDay.fromJson(d))
              .toList() ??
          [],
      teachIndividual: json['teach_individual'] == 1,
      individualHourPrice: json['individual_hour_price'] != null
          ? double.parse(json['individual_hour_price'].toString())
          : 0.0,
      teachGroup: json['teach_group'] == 1,
      groupHourPrice: json['group_hour_price'] != null
          ? double.parse(json['group_hour_price'].toString())
          : 0.0,
      maxGroupSize: json['max_group_size'],
      minGroupSize: json['min_group_size'],
      teacherLevels: (json['teacher_levels'] as List?)
              ?.map((l) => TeacherLevel.fromJson(l))
              .toList() ??
          [],
      teacherClasses: (json['teacher_classes'] as List?)
              ?.map((c) => TeacherClass.fromJson(c))
              .toList() ??
          [],
      teacherSubjects: (json['teacher_subjects'] as List?)
              ?.map((s) => TeacherSubject.fromJson(s))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'phone_number': phoneNumber,
      'email_verified_at': emailVerifiedAt,
      'role_id': roleId,
      'gender': gender,
      'nationality': nationality,
      'verification_code': verificationCode,
      'social_provider': socialProvider,
      'social_provider_id': socialProviderId,
      'is_active': isActive,
      'profile_image': profileImage,
      'reviews': reviews.map((r) => r.toJson()).toList(),
      'rating': rating,
      'bio': bio,
      'total_students': totalStudents,
      'verified': verified,
      'service': service,
      'available_times': availableTimes.map((d) => d.toJson()).toList(),
      'teach_individual': teachIndividual ? 1 : 0,
      'individual_hour_price': individualHourPrice,
      'teach_group': teachGroup ? 1 : 0,
      'group_hour_price': groupHourPrice,
      'max_group_size': maxGroupSize,
      'min_group_size': minGroupSize,
      'teacher_levels': teacherLevels.map((l) => l.toJson()).toList(),
      'teacher_classes': teacherClasses.map((c) => c.toJson()).toList(),
      'teacher_subjects': teacherSubjects.map((s) => s.toJson()).toList(),
    };
  }

  // CopyWith method for easy updates
  TeacherModel copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? emailVerifiedAt,
    int? roleId,
    String? gender,
    String? nationality,
    String? verificationCode,
    String? socialProvider,
    String? socialProviderId,
    int? isActive,
    String? profileImage,
    List<Review>? reviews,
    double? rating,
    String? bio,
    int? totalStudents,
    bool? verified,
    String? service,
    List<AvailableDay>? availableTimes,
    bool? teachIndividual,
    double? individualHourPrice,
    bool? teachGroup,
    double? groupHourPrice,
    int? maxGroupSize,
    int? minGroupSize,
    List<TeacherLevel>? teacherLevels,
    List<TeacherClass>? teacherClasses,
    List<TeacherSubject>? teacherSubjects,
  }) {
    return TeacherModel(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
      roleId: roleId ?? this.roleId,
      gender: gender ?? this.gender,
      nationality: nationality ?? this.nationality,
      verificationCode: verificationCode ?? this.verificationCode,
      socialProvider: socialProvider ?? this.socialProvider,
      socialProviderId: socialProviderId ?? this.socialProviderId,
      isActive: isActive ?? this.isActive,
      profileImage: profileImage ?? this.profileImage,
      reviews: reviews ?? this.reviews,
      rating: rating ?? this.rating,
      bio: bio ?? this.bio,
      totalStudents: totalStudents ?? this.totalStudents,
      verified: verified ?? this.verified,
      service: service ?? this.service,
      availableTimes: availableTimes ?? this.availableTimes,
      teachIndividual: teachIndividual ?? this.teachIndividual,
      individualHourPrice: individualHourPrice ?? this.individualHourPrice,
      teachGroup: teachGroup ?? this.teachGroup,
      groupHourPrice: groupHourPrice ?? this.groupHourPrice,
      maxGroupSize: maxGroupSize ?? this.maxGroupSize,
      minGroupSize: minGroupSize ?? this.minGroupSize,
      teacherLevels: teacherLevels ?? this.teacherLevels,
      teacherClasses: teacherClasses ?? this.teacherClasses,
      teacherSubjects: teacherSubjects ?? this.teacherSubjects,
    );
  }
}

// ============================================
// Usage Example
// ============================================

/*
// Parse from JSON
final teacher = TeacherModel.fromJson(jsonData);

// Access data
print(teacher.fullName); // "meido momo"
print(teacher.individualHourPrice); // 100.0
print(teacher.availableTimes[0].day); // "الاحد"
print(teacher.availableTimes[0].times[0].time); // "5:00 PM"
print(teacher.teacherSubjects[0].title); // "رياضيات"

// Convert to JSON
final json = teacher.toJson();

// Update teacher
final updatedTeacher = teacher.copyWith(
  rating: 4.9,
  totalStudents: 125,
);
*/