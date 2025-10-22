import '../../domain/entities/list_entity.dart';

class ListModel extends ListItem{
  ListModel({required super.id, required super.task});
  
  factory ListModel.fromJson(Map<String, dynamic> json){
    return ListModel(
      id: json['id'],
      task: json['task']
    );
  }

  Map<String,dynamic> toJson(){
    return {
      'id':id,
      'task':task
    };
  }
}