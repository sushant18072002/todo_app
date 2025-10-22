import 'package:to_do_app/feature/list/data/models/list_model.dart';
import 'package:to_do_app/feature/list/domain/entities/list_entity.dart';

import '../../domain/repositories/list_repositries.dart';
import '../data_sources/remote_data_soucre.dart';

class ListRepoImp extends ListRepo {
  final ListDataSource listDataSource;

  ListRepoImp({required this.listDataSource});

  @override
  Future<bool> addList(List<ListItem> Items)async { 
    List<ListModel> itemsListModel=Items.map((Item)=>ListModel(id:Item.id , task: Item.task)).toList();
    return  await listDataSource.addList(itemsListModel);
  }

  @override
  Future<bool> deleteList(String Id) async{
    return  await listDataSource.deleteList(Id);
  }

  @override
  Future<List<ListItem>> getList() async{
     List<ListModel> itemsListModel= await listDataSource.getList();
     List<ListItem> listItem=itemsListModel.map((Item)=>ListItem(id:Item.id , task: Item.task)).toList();
   return listItem;
  }

  @override
  Future<bool> updateList(ListItem listItem) async{
    ListModel listModel=ListModel(id: listItem.id,task: listItem.task);
   return  await listDataSource.updateList(listModel);
  }
}