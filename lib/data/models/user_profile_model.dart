

import 'package:ewan_mobile_app/data/models/certificates_model.dart';
import 'package:ewan_mobile_app/data/models/payment_info_model.dart';
import 'package:ewan_mobile_app/data/models/user_model.dart';

class UserProfileModel {
final int id ;
final int user_id;
final String user_bio;
final String user_description;
final String profile_photo;
final bool verified;
  // final CertificatesModel? certificates;
  final List<String>? certificates;
  final PaymentInfoModel? paymentInfo; 
  


UserProfileModel({
  required this.id,
  required this.user_id,
  required this.user_bio,
  required this.user_description,
  required this.profile_photo,
  required this.verified,
  this.certificates,
  this.paymentInfo

});

UserProfileModel copyWith({
  int? id,
  int? user_id,
  String? user_bio,
  String? user_description,
  String? profile_photo,
  bool? verified,
  // CertificatesModel? certificates,
  List<String>? certificates,
    PaymentInfoModel? paymentInfo
}) {
  return UserProfileModel(
    id: id ?? this.id,
    user_id: user_id ?? this.user_id,
    user_bio: user_bio ?? this.user_bio,
    user_description: user_description ?? this.user_description,
    profile_photo: profile_photo ?? this.profile_photo,
    verified: verified ?? this.verified,
      certificates: certificates ?? this.certificates,
      paymentInfo: paymentInfo ?? this.paymentInfo
  );
}

factory UserProfileModel.fromJson(Map<String,dynamic> json){
  return UserProfileModel(
    id: json['id'], 
    user_id: json['user_id'], 
    user_bio: json['user_bio'], 
    user_description: json['user_description'], 
    profile_photo: json['profile_photo'], 
    verified: json['verified'],
      certificates: json['cerificates'] != null
          ? json['cerificates'] : null,
      // certificates: json['cerificates'] != null
      //     ? CertificatesModel.fromJson(json['cerificates']) : null,
      paymentInfo: json['paymentInfo'] != null
          ? PaymentInfoModel.fromJson(json['paymentInfo']) : null,
    );
}


Map<String, dynamic> toJson(){
  return {
    'id': id,
    'user_id' : user_id,
    'user_bio' : user_bio,
    'user_description' : user_description,
    'profile_photo' : profile_photo,
    'verified' : verified,
     'cerificates' : certificates,
    //  'cerificates' : certificates?.toJson(),
      'paymentInfo' : paymentInfo?.toJson(),
  };
}

 

}