import 'package:to_do_app/feature/list/domain/entities/list_entity.dart';
import 'package:to_do_app/feature/list/domain/repositories/list_repositries.dart';

class DeleteListItemUseCase{
  final ListRepo listRepo;
  
  DeleteListItemUseCase({required this.listRepo});

  Future<bool> call(String id) async{
    return await listRepo.deleteList(id);
  }
}