import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:to_do_app/feature/list/data/models/list_model.dart';
import 'package:get_storage/get_storage.dart';

abstract class ListDataSource{
  
  Future<List<ListModel>> getList();
  Future<bool> deleteList(String Id);
  Future<bool> addList(List<ListModel> Items);
  Future<bool> updateList(ListModel listModel);
}

class ListDataSourceIml implements ListDataSource{
  GetStorage storage=GetStorage();
  String keyId='id';
  String keyItem='task';
  String keyList='list';
  @override
  Future<List<ListModel>> getList() async {
    final List<dynamic> items=await storage.read(keyList)??[];
     try{
      return items.map((element)=> ListModel.fromJson(element)).toList();
  }
  catch(e){
    print("getList "+e.toString());
    rethrow;
  }

  }
  
  @override
  Future<bool> addList(List<ListModel> Items)async {
    try{
    List<Map<String,dynamic>> data=Items.map((e)=>e.toJson()).toList();
    await storage.write(keyList,data);
    return true;
    }
    catch(e){
      print("addList "+e.toString());
      return false;
    }
  }
  
  @override
  Future<bool> deleteList(String Id) async{
    try{
    final items=await getList();
    items.removeWhere((ele)=>ele.id==Id);
    saveItems(items);
    return true;
    }
    catch(e){
      return false;
    }
  }
  
  @override
  Future<bool> updateList(ListModel listModel) async {
    try{
     final List<ListModel> listItem=await getList();
     final index=listItem.indexWhere((ele)=>ele.id==listModel.id);
     if(index!=-1){
      listItem[index]=listModel;
      saveItems(listItem);
     }
     return true;
    }
    catch(e){
      return false;
    }

  }
   void saveItems(List<ListModel> listItem){
     List<Map<String,dynamic>> data=listItem.map((e)=>e.toJson()).toList();
    storage.write(keyList, data);
   }
}