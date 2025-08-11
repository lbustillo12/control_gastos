import 'package:get/get.dart';

class UserController extends GetxController {
  var username = ''.obs;

  void setUser(String name) {
    username.value = name;
  }

  void logout() {
    username.value = '';
  }

  bool get isLoggedIn => username.value.isNotEmpty;
}
