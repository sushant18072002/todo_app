import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:to_do_app/feature/list/domain/entities/list_entity.dart';
import 'package:to_do_app/feature/list/presentation/controller/list_controller.dart';

import '../../../../app/theme/themeControler.dart';
import '../widgets/item_from_dailog.dart';

class HomePage extends GetView<ListController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: appBarWidget(), body: bodyUi());
  }

  AppBar appBarWidget() {
    ThemeController themeController = Get.find();
    return AppBar(
      title: Text("Todo"),
      actions: [
        ElevatedButton.icon(
          onPressed: () async {
            String? task = await ItemFromDailog.open(null, null);
            if (task != null) {
              controller.addItem(task);
            }
          },
          label: Icon(Icons.add),
        ),
        Obx(
          () => Switch(
            value: themeController.isDarkMode.value,
            onChanged: (value) => themeController.toggleTheme(),
          ),
        ),
      ],
    );
  }

  Widget bodyUi() {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }
      return listViewWidget();
    });
  }

  Widget listViewWidget() {
    return ListView.separated(
      itemBuilder: (context, index) {
        return listItemWidget(controller.listItems[index]);
      },
      separatorBuilder: (context, index) {
        return SizedBox(height: 4);
      },
      itemCount: controller.listItems.length,
      shrinkWrap: true,
    );
  }

  Widget listItemWidget(ListItem listItem) {
    return Column(
      children: [
        Text(listItem.task),
        Row(
          children: [
            ElevatedButton(
              onPressed: () async {
                String? task = await ItemFromDailog.open(
                  listItem.task,
                  listItem.id,
                );
                if (task != null) {
                  ListItem item = ListItem(id: listItem.id, task: task);
                  controller.updateItem(item);
                }
              },
              child: Text('Update'),
            ),
            ElevatedButton(
              onPressed: () {
                controller.deleItem(listItem.id);
              },
              child: Text('Delete'),
            ),
          ],
        ),
      ],
    );
  }
}
