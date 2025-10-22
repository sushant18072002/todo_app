import 'package:to_do_app/feature/list/domain/entities/list_entity.dart';
import 'package:to_do_app/feature/list/domain/repositories/list_repositries.dart';

class AddListItemUseCase{
  final ListRepo listRepo;
  
  AddListItemUseCase({required this.listRepo});

  Future<bool> call(List<ListItem> Items) async{
    return await listRepo.addList(Items);
  }
}