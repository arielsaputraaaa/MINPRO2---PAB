import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import 'dashboard_page.dart';

class LoginPage extends StatelessWidget {

  final user = TextEditingController();
  final pass = TextEditingController();

  final AuthController auth = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(

        child: Container(

          width: 320,
          padding: EdgeInsets.all(25),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
              )
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Icon(Icons.store,
                  size: 70,
                  color: Colors.orange),

              SizedBox(height: 20),

              TextField(
                controller: user,
                decoration: InputDecoration(
                  labelText: "Username",
                ),
              ),

              TextField(
                controller: pass,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                ),
              ),

              SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                ),
                onPressed: () async {

                  bool success =
                      await auth.login(user.text, pass.text);

                  if (success) {

                    Get.off(DashboardPage());

                  } else {

                    Get.snackbar(
                      "Error",
                      "Login gagal",
                    );

                  }

                },
                child: Text("Login"),
              )

            ],
          ),
        ),
      ),
    );
  }
}