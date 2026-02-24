import 'package:get/get.dart';
import 'package:daily_health_tracker/models/user_model.dart';
import 'package:daily_health_tracker/services/auth_service.dart';
import 'package:daily_health_tracker/routes/app_routes.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();

  final Rx<UserModel?> user = Rx<UserModel?>(null);
  final RxBool isLoading = false.obs;

  bool get isLoggedIn => user.value != null;

  @override
  void onInit() {
    super.onInit();
    _checkExistingLogin();
  }

  Future<void> _checkExistingLogin() async {
    isLoading.value = true;
    user.value = await _authService.getCurrentUser();
    isLoading.value = false;
  }

  Future<void> signInWithGoogle() async {
    isLoading.value = true;
    final result = await _authService.signInWithGoogle();
    if (result != null) {
      user.value = result;
      Get.offAllNamed(AppRoutes.dashboard);
    } else {
      Get.snackbar(
        'Sign-In Failed',
        'Could not sign in with Google. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
    isLoading.value = false;
  }

  Future<void> signOut() async {
    await _authService.signOut();
    user.value = null;
    Get.offAllNamed(AppRoutes.login);
  }
}
