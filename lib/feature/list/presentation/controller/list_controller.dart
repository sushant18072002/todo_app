import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:to_do_app/feature/list/domain/entities/list_entity.dart';
import 'package:to_do_app/feature/list/domain/usecases/get_list_usecase.dart' show GetListItemUseCase;
import 'package:uuid/uuid.dart';

import '../../domain/usecases/add_list_usecase.dart';
import '../../domain/usecases/delete_list_usecase.dart';
import '../../domain/usecases/update_list.dart';

class ListController extends GetxController {
  final AddListItemUseCase addListItemUseCase;
  final DeleteListItemUseCase deleteListItemUseCase;
  final GetListItemUseCase getListItemUseCase;
  final UpdateListItemUseCase updateListItemUseCase;
  final Uuid uuid;

  ListController(
    {
    required this.addListItemUseCase,
    required this.getListItemUseCase,
    required this.deleteListItemUseCase,
    required this.updateListItemUseCase,
    required this.uuid
    }
  );

  final RxList<ListItem> listItems=<ListItem>[].obs;
  final RxBool isLoading=false.obs;
  
  @override
  void onInit(){
    loadlistItem();
  }

  Future<void> loadlistItem()async{
    try{
     isLoading.value=true;
     final result= await getListItemUseCase.call();
     listItems.value=result;
    }
    catch(e){
      print(e.toString());
      Get.snackbar('Error','Failed to get Details');
    }
    finally{
      isLoading.value=false;
    }
  }

  Future<void> addItem(String task)async{
    ListItem listItem=ListItem(id: uuid.v1(),task: task);
    listItems.add(listItem);
    try{
      final result=await addListItemUseCase.call(listItems);
      if(result){
        Get.snackbar('Success','Successfully added the Details');
        loadlistItem();
      }
      else{
        Get.snackbar('Error','Failed to update Details');
      }
    }
    catch(e){
        Get.snackbar('Error','Failed to update Details');
    }
  }

  Future<void> deleItem(String id)async{

    try{
      final result=await deleteListItemUseCase.call(id);
      if(result){
        Get.snackbar('Success','Successfully added the Details');
        loadlistItem();
      }
      else{
        Get.snackbar('Error','Failed to update Details');
      }
    }
    catch(e){
        Get.snackbar('Error','Failed to update Details');
    }
  }

  Future<void> updateItem(ListItem item)async{
    try{
      final result=await updateListItemUseCase.call(item);
      if(result){
        Get.snackbar('Success','Successfully added the Details');
        loadlistItem();
      }
      else{
        Get.snackbar('Error','Failed to update Details');
      }
    }
    catch(e){
        Get.snackbar('Error','Failed to update Details');
    }
  }
}
