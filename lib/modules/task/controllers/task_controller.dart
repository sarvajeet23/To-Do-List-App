import 'dart:developer';
import 'package:get/get.dart';
import 'package:taskapp/models/task_model.dart';
import 'package:taskapp/routes/route_management.dart';
import 'package:taskapp/services/task_firestore_service.dart';

enum LoadingStatus { loading, done, error }

class TaskController extends GetxController {
  final _firestoreService = TaskFirestoreService();
  var loadingStatus = LoadingStatus.done;

  List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  void _initialize() async {
    _getAllTasks();
  }

  @override
  void onInit() {
    // When controller is initialized, make sure tasks are empty
    // and fetched for the new user.
    _tasks.clear();
    super.onInit();
  }

  Future<void> _getAllTasks({bool isLoading = true}) async {
    if (isLoading) {
      loadingStatus = LoadingStatus.loading;
      update();
    }
    try {
      _tasks = await _firestoreService.getTasks();
      loadingStatus = LoadingStatus.done;
      update();
      log("_getAllTasks => ${_tasks.length} tasks found");
    } catch (e) {
      loadingStatus = LoadingStatus.error;
      update();
      log("_getAllTasks error => $e");
    }
  }

  void onCheckboxTap(bool? val, int index) {
    if (val == true) {
      _tasks[index].status = "Completed";
    } else {
      _tasks[index].status = "Pending";
    }
    update();

    final model = _tasks[index];
    _updateTask(model);
  }

  Future<void> _updateTask(Task model) async {
    try {
      await _firestoreService.updateTask(model);
      log("_updateTask successful");
    } catch (e) {
      log("_updateTask error => $e");
    }
  }

  Future<void> addTask(
    String title,
    String description,
    String status,
    int priority, {
    bool isUpdate = false,
    Task? model,
  }) async {
    try {
      final task = Task(
        id: isUpdate ? model?.id : null,
        title: title,
        description: description,
        status: status,
        priority: priority,
        priorityColorHex: isUpdate ? model?.priorityColorHex : "0XFF3454",
        timestamp: DateTime.now(),
      );

      if (isUpdate) {
        await _firestoreService.updateTask(task);
      } else {
        await _firestoreService.addTask(task);
      }

      _getAllTasks(isLoading: false);
    } catch (e) {
      log("addTask error => $e");
    }
  }

  Future<void> deleteTask(String taskId) async {
    try {
      await _firestoreService.deleteTask(taskId);
      _getAllTasks(isLoading: false);
    } catch (e) {
      log("deleteTask error => $e");
    }
  }

  @override
  void onReady() {
    _initialize();
    super.onReady();
  }

  Future<void> onRefresh() async => _getAllTasks();

  void onTaskTap(Task model) => RouteManagement.addTaskPage(model: model);
}
