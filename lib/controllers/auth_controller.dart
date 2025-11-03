import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';
import '../models/user.dart';

class AuthController extends GetxController {
  var isLoggedIn = false.obs;
  var token = ''.obs;
  var user = Rxn<User>();
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  /// Check apakah user sudah login (ada token tersimpan)
  void checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedToken = prefs.getString('token');
    if (savedToken != null) {
      token.value = savedToken;
      isLoggedIn.value = true;
    }
  }

  //Login User
  Future<void> login(String username, String password) async {
    isLoading(true);
    try {
      var response = await ApiService.login(username, password);
      token.value = response['token'];
      isLoggedIn.value = true;

      // Simpan token ke SharedPreferences
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString('token', token.value);

      Get.snackbar('Success', 'Login Successful');
      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar('Error', 'Login Failed : $e');
    } finally {
      isLoading(false);
    }
  }

  ///logout user
  void logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove('token');
    token.value = '';
    isLoggedIn.value = false;
    Get.offAllNamed('/');
  }
}
