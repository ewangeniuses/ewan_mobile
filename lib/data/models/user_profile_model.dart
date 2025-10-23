

import 'package:ewan_mobile_app/data/models/certificates_model.dart';
import 'package:ewan_mobile_app/data/models/payment_info_model.dart';
import 'package:ewan_mobile_app/data/models/user_model.dart';

class UserProfileModel {
final int id ;
final int user_id;
final String user_bio;

final String profile_photo;
final bool? verified;
final bool? is_active;
final bool? teach_individual;
final double individual_hour_price;
final bool? teach_group;
final double group_hour_price;
final int max_group_size;
final int min_group_size;
final List<Map<String, dynamic>>? teacher_services;



  // final CertificatesModel? certificates;
  final String? certificate;
  final String? resume;
  // final PaymentInfoModel? paymentInfo; 
  


UserProfileModel({
  required this.id,
  required this.user_id,
  required this.user_bio,
 
  required this.profile_photo,
  required this.verified,
  this.certificate,
  this.resume,
  this.teacher_services,
  this.is_active = false,
  this.teach_individual = false,
  this.individual_hour_price = 0.0,
  this.teach_group = false,
  this.group_hour_price = 0.0,
  this.max_group_size = 0,
  this.min_group_size = 0,

});

UserProfileModel copyWith({
  int? id,
  int? user_id,
  String? user_bio,
  
  String? profile_photo,
  bool? verified,
  // CertificatesModel? certificates,
  String? certificate,
  String? resume,
  List<Map<String, dynamic>>? teacher_services,
  
  bool? is_active,
  bool? teach_individual,
  double? individual_hour_price,
  bool? teach_group,
  double? group_hour_price,
  int? max_group_size,
  int? min_group_size,
}) {
  return UserProfileModel(
    id: id ?? this.id,
    user_id: user_id ?? this.user_id,
    user_bio: user_bio ?? this.user_bio,
   
    profile_photo: profile_photo ?? this.profile_photo,
    verified: verified ?? this.verified,
      certificate: certificate ?? this.certificate,
      resume: resume ?? this.resume,
      teacher_services: teacher_services ?? this.teacher_services,
    is_active: is_active ?? this.is_active,
    teach_individual: teach_individual ?? this.teach_individual,
    individual_hour_price: individual_hour_price ?? this.individual_hour_price,
    teach_group: teach_group ?? this.teach_group,
    group_hour_price: group_hour_price ?? this.group_hour_price,
    max_group_size: max_group_size ?? this.max_group_size,
    min_group_size: min_group_size ?? this.min_group_size,
  );
}

factory UserProfileModel.fromJson(Map<String,dynamic> json){
  return UserProfileModel(
    id: json['id'], 
    user_id: json['user_id'], 
    user_bio: json['bio'], 
 
    profile_photo: json['profile_photo'], 
    verified:(json['verified'] == 1 || json['verified'] == true),
      certificate: json['certificate'] != null
          ? json['certificate'] : null,
      resume: json['resume'] != null
          ? json['resume'] : null,
      teacher_services: json['teacher_services'] != null
          ? List<Map<String, dynamic>>.from(json['teacher_services']) : null,
     
      is_active: (json['is_active'] == 1 || json['is_active'] == true),
      teach_individual: (json['teach_individual'] == 1 || json['teach_individual'] == true),
      individual_hour_price: (json['individual_hour_price'] != null) ? (json['individual_hour_price'] as num).toDouble() : 0.0,
      teach_group: (json['teach_group'] == 1 || json['teach_group'] == true),
      group_hour_price: (json['group_hour_price'] != null) ? (json['group_hour_price'] as num).toDouble() : 0.0,
      max_group_size: json['max_group_size'] ?? 0,
      min_group_size: json['min_group_size'] ?? 0,
    );
}


Map<String, dynamic> toJson(){
  return {
    'id': id,
    'user_id' : user_id,
    'user_bio' : user_bio,
   
    'profile_photo' : profile_photo,
    'verified' : verified,
     'certificate' : certificate,
      'resume' : resume,
      'teacher_services' : teacher_services,
    //  'cerificates' : certificates?.toJson(),
    'is_active' : is_active,
    'teach_individual' : teach_individual,
    'individual_hour_price' : individual_hour_price,
    'teach_group' : teach_group,
    'group_hour_price' : group_hour_price,
    'max_group_size' : max_group_size,
    'min_group_size' : min_group_size,

  };
}

 

}