import 'package:to_do_app/feature/list/domain/entities/list_entity.dart';
import 'package:to_do_app/feature/list/domain/repositories/list_repositries.dart';

class UpdateListItemUseCase{
  final ListRepo listRepo;
  
  UpdateListItemUseCase({required this.listRepo});

  Future<bool> call(ListItem listItem) async{
    return await listRepo.updateList(listItem);
  }
}