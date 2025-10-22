import 'package:get/get.dart';
import 'package:to_do_app/feature/list/data/data_sources/remote_data_soucre.dart';
import 'package:to_do_app/feature/list/data/repositories/list_repositories.dart';
import 'package:to_do_app/feature/list/domain/repositories/list_repositries.dart';
import 'package:to_do_app/feature/list/domain/usecases/add_list_usecase.dart';
import 'package:to_do_app/feature/list/domain/usecases/get_list_usecase.dart';
import 'package:uuid/uuid.dart';

import '../../domain/usecases/delete_list_usecase.dart';
import '../../domain/usecases/update_list.dart';
import '../controller/list_controller.dart';

class ListBinding extends Bindings {
  @override
  void dependencies() {
     Get.lazyPut<ListDataSource>(()=>ListDataSourceIml());
     Get.lazyPut<ListRepo>(()=>ListRepoImp(listDataSource: Get.find()));
     Get.lazyPut<GetListItemUseCase>(()=>GetListItemUseCase(listRepo:  Get.find()));
     Get.lazyPut<AddListItemUseCase>(()=>AddListItemUseCase(listRepo:  Get.find()));
     Get.lazyPut<DeleteListItemUseCase>(()=>DeleteListItemUseCase(listRepo:  Get.find()));
     Get.lazyPut<GetListItemUseCase>(()=>GetListItemUseCase(listRepo:  Get.find()));
     Get.lazyPut<UpdateListItemUseCase>(()=>UpdateListItemUseCase(listRepo:  Get.find()));
     Get.lazyPut<Uuid>(()=>Uuid());
     Get.lazyPut<ListController>(()=>ListController(
      addListItemUseCase:   Get.find(),
      deleteListItemUseCase: Get.find(),
      getListItemUseCase: Get.find(),
      updateListItemUseCase: Get.find(),
      uuid: Get.find(),
      ));
     

  }

}