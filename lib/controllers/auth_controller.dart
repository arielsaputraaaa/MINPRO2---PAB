import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthController extends GetxController {

  final supabase = Supabase.instance.client;

  var username = "".obs;

  Future<bool> login(String user, String pass) async {

    final data = await supabase
        .from('admin')
        .select()
        .eq('username', user)
        .eq('password', pass)
        .maybeSingle();

    if (data != null) {

      username.value = data['username'];

      return true;

    }

    return false;
  }

  Future updatePassword(String newPass) async {

    await supabase
        .from('admin')
        .update({
          "password": newPass
        })
        .eq('username', username.value);

  }

  void logout() {

    username.value = "";

  }

}