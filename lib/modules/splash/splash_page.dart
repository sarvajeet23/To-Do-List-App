import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskapp/routes/app_routes.dart';
import 'package:taskapp/services/auth_service.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Get.find<AuthService>();

    Future.delayed(
      const Duration(seconds: 3),
      () {
        if (authService.currentUser != null) {
          Get.offAllNamed(AppRoutes.homePage);
        } else {
          Get.offAllNamed(AppRoutes.loginPage);
        }
      },
    );

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.deepPurple,
              Colors.purpleAccent,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            /// App Icon
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.task_alt,
                size: 50,
                color: Colors.deepPurple,
              ),
            ),

            SizedBox(height: 20),

            /// App Name
            Text(
              "Task Manager",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            SizedBox(height: 10),

            /// Tagline
            Text(
              "Manage your tasks efficiently",
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),

            SizedBox(height: 40),

            /// Loading Indicator
            CircularProgressIndicator(
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
