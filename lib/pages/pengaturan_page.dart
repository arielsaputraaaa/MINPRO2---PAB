import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import 'login_page.dart';

class PengaturanPage extends StatelessWidget {

  final passBaru = TextEditingController();

  final AuthController auth = Get.find();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Pengaturan"),
      ),

      body: Padding(

        padding: EdgeInsets.all(20),

        child: Column(

          children: [

            Text(
              "Username: ${auth.username}",
              style: TextStyle(fontSize: 18),
            ),

            SizedBox(height: 20),

            TextField(
              controller: passBaru,
              decoration: InputDecoration(
                labelText: "Password Baru",
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(

              onPressed: () {

                auth.updatePassword(passBaru.text);

                Get.snackbar(
                    "Success",
                    "Password berhasil diubah");

              },

              child: Text("Update Password"),

            ),

            SizedBox(height: 20),

            ElevatedButton(

              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red),

              onPressed: () {

                auth.logout();

                Get.offAll(LoginPage());

              },

              child: Text("Logout"),

            )

          ],

        ),
      ),
    );
  }
}