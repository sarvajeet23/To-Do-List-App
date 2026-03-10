import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskapp/modules/auth/auth_controller.dart';
import 'package:taskapp/modules/task/components/task_card.dart';
import 'package:taskapp/modules/task/controllers/task_controller.dart';
import 'package:taskapp/services/auth_service.dart';
import 'package:taskapp/utils/app_style.dart';
import 'components/task_page_sliver_appbar.dart';

class TaskPage extends StatelessWidget {
  const TaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Get.find<AuthService>();
    final authController = Get.put(AuthController());

    return Scaffold(
      drawer: Obx(() {
        final user = authService.currentUser;
        return Drawer(
          child: Column(
            children: [
              UserAccountsDrawerHeader(
                accountName: Text(user?.displayName ?? "User"),
                accountEmail: Text(user?.email ?? ""),
                currentAccountPicture: const CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 40,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text("Home"),
                onTap: () => Get.back(),
              ),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text("Settings"),
                onTap: () {},
              ),
              const Spacer(),
              const Divider(),
              InkWell(
                onTap: authController.logout,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout, color: Colors.red),
                      SizedBox(width: 8),
                      Text(
                        "Logout",
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
      body: GetBuilder<TaskController>(
        builder: (controller) {
          if (controller.loadingStatus == LoadingStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (controller.loadingStatus == LoadingStatus.error) {
            return Center(
              child: Text(
                "Error occured!",
                style: AppStyles.style16Bold.copyWith(color: Colors.red),
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: controller.onRefresh,
            child: CustomScrollView(
              physics:const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
              slivers: [
                HomePageSliverAppBar(controller: controller),
                if (controller.tasks.isEmpty)
                 const SliverFillRemaining(
                    child: Center(
                      child: Text("No Data Found"),
                    ),
                  ),
                SliverList.builder(
                  itemCount: controller.tasks.length,
                  itemBuilder: (context, index) {
                    final model = controller.tasks[index];
                    // log("isCompleted ${model.status}");

                    return TaskCard(
                      onTap: () => controller.onTaskTap(model),
                      title: model.title,
                      description: model.description,
                      priority: model.priority,
                      status: model.status,
                      isCompleted: model.status == 'Completed' ? true : false,
                      toggleCheckbox: (val) => controller.onCheckboxTap(val, index),
                      onDelete: () => controller.deleteTask(model.id ?? ""),
                    );
                  },
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
