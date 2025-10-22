import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:to_do_app/feature/list/domain/entities/list_entity.dart';

class ItemFromDailog {
  static Future<String?> open(String? task,String? id) async{
    final itemController=TextEditingController();
    itemController.text=task??'';
    String? listItem;
    await Get.defaultDialog(
      title: id==null?"Add Task":"Edit Task",
      content: Column(
        children: [
          TextField(
            controller: itemController,
            decoration: InputDecoration(labelText: 'Task'),
          ),
          SizedBox(height: 10,),
          ElevatedButton(onPressed: (){
             if(itemController.text.isNotEmpty){
              listItem=itemController.text;
              Get.back();
             }
          }, child: 
          Text('Save')
          )
        ],
      )
    );
    return listItem;
  }
}