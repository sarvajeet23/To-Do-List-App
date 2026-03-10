import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taskapp/modules/auth/auth_controller.dart';
import 'package:taskapp/routes/app_routes.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return Scaffold(
      body: Stack(
        children: [

          /// Top Gradient Background
          Container(
            height: 260,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple, Colors.purple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          /// Page Content
          SingleChildScrollView(
            child: Column(
              children: [

                const SizedBox(height: 80),

                /// App Icon
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.task_alt, size: 40, color: Colors.purple),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Task Manager",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 40),

                /// Login Card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [

                          /// Email
                          TextField(
                            controller: controller.emailController,
                            decoration: const InputDecoration(
                              labelText: "Email",
                              prefixIcon: Icon(Icons.email),
                              border: OutlineInputBorder(),
                            ),
                          ),

                          const SizedBox(height: 16),

                          /// Password
                          TextField(
                            controller: controller.passwordController,
                            obscureText: true,
                            decoration: const InputDecoration(
                              labelText: "Password",
                              prefixIcon: Icon(Icons.lock),
                              border: OutlineInputBorder(),
                            ),
                          ),

                          const SizedBox(height: 20),

                          /// Error Message
                          Obx(() => controller.errorMessage.value.isNotEmpty
                              ? Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: Text(
                                    controller.errorMessage.value,
                                    style: const TextStyle(color: Colors.red),
                                  ),
                                )
                              : const SizedBox()),

                          /// Login Button
                          Obx(() => controller.isLoading.value
                              ? const CircularProgressIndicator()
                              : ElevatedButton(
                                  onPressed: controller.login,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue,
                                    foregroundColor: Colors.white,
                                    minimumSize:
                                        const Size(double.infinity, 50),
                                  ),
                                  child: const Text("Login"),
                                )),

                          const SizedBox(height: 12),

                          /// Google Login
                          OutlinedButton(
                            onPressed: controller.signInWithGoogle,
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(double.infinity, 50),
                            ),
                            child: const Text("Sign in with Google"),
                          ),

                          const SizedBox(height: 12),

                          /// Signup
                          TextButton(
                            onPressed: () =>
                                Get.toNamed(AppRoutes.signupPage),
                            child: const Text(
                              "Don't have an account? Sign up",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}