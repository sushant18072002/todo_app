import 'package:get/get_navigation/get_navigation.dart';
import 'package:to_do_app/app/routes/app_routes.dart';
import 'package:to_do_app/feature/list/presentation/bindings/list_binding.dart';
import 'package:to_do_app/feature/list/presentation/page/list_page.dart';

class AppPages {
  static String get initail=>AppRoutes.INITIAL;

  static final routes=[
    GetPage(name: AppRoutes.INITIAL, page:()=> HomePage(),
    binding: ListBinding()
    )
  ];
}