import '../../data/models/list_model.dart';
import '../entities/list_entity.dart';

abstract class ListRepo{
  Future<List<ListItem>> getList();
  Future<bool> deleteList(String Id);
  Future<bool> addList(List<ListItem> Items);
  Future<bool> updateList(ListItem listModel);
}