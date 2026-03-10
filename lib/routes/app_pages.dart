import 'package:get/get.dart';
import 'package:taskapp/modules/add_task/add_task_page.dart';
import 'package:taskapp/modules/auth/auth_binding.dart';
import 'package:taskapp/modules/auth/login_page.dart';
import 'package:taskapp/modules/auth/signup_page.dart';
import 'package:taskapp/modules/splash/splash_page.dart';
import 'package:taskapp/modules/task/task_page.dart';
import 'package:taskapp/routes/app_routes.dart';

class Routes {
  static List<GetPage> pages = [
    GetPage(name: AppRoutes.initial, page: SplashPage.new),
    GetPage(name: AppRoutes.homePage, page: TaskPage.new),
    GetPage(name: AppRoutes.addTaskPage, page: AddTaskPage.new),
    GetPage(
      name: AppRoutes.loginPage,
      page: LoginPage.new,
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.signupPage,
      page: SignupPage.new,
      binding: AuthBinding(),
    ),
  ];
}
