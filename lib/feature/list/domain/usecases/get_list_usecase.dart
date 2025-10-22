import 'package:to_do_app/feature/list/domain/entities/list_entity.dart';
import 'package:to_do_app/feature/list/domain/repositories/list_repositries.dart';

class GetListItemUseCase{
  final ListRepo listRepo;
  
  GetListItemUseCase({required this.listRepo});

  Future<List<ListItem>> call() async{
    return await listRepo.getList();
  }
}