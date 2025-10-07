

class SubjectModel {
  final int id;
  final String title;

  SubjectModel({ required this.id, required this.title });

  factory SubjectModel.fromJson(Map<String , dynamic> json){
    return SubjectModel(id: json['id'], title: json['title']);
  }
}