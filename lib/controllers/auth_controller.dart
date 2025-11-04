import 'package:get/get.dart';


class AuthController extends GetxController {
final email = ''.obs;
final password = ''.obs;


void login() {
// Karena aplikasi statis, kita hanya melakukan simulasi login
if (email.value.isNotEmpty && password.value.isNotEmpty) {
// langsung ke home
Get.offNamed('/home');
} else {
Get.snackbar('Error', 'Email dan Password harus diisi');
}
}
}