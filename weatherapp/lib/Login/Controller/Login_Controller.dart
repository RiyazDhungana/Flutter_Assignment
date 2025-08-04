import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final FirebaseAuth auth = FirebaseAuth.instance;

  // Current Firebase user observable
  Rx<User?> firebaseUser = FirebaseAuth.instance.currentUser.obs;

  // Loading and error states
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  // Ignore auth changes flag (used during registration sign out)
  bool _ignoreAuthChange = false;

  @override
  void onReady() {
    super.onReady();

    // Bind user changes stream to firebaseUser
    firebaseUser.bindStream(auth.userChanges());

    // React to auth state changes
    ever(firebaseUser, _setInitialScreen);
  }

  void _setInitialScreen(User? user) {
    if (_ignoreAuthChange) return;

    if (user == null) {
      Get.offAllNamed('/login'); // Not logged in: go to login screen
    } else {
      Get.offAllNamed('/home'); // Logged in: go to weather home screen
    }
  }

  // Register new user
  Future<void> register(String email, String password) async {
    isLoading.value = true;
    errorMessage.value = '';
    _ignoreAuthChange = true;

    try {
      await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await auth.signOut(); // Force logout so user can login manually
      Get.snackbar("Success", "Account created! Please log in.");
      Get.offAllNamed('/login');
    } on FirebaseAuthException catch (e) {
      errorMessage.value = e.message ?? 'Registration failed';
      Get.snackbar("Error", errorMessage.value);
    } catch (_) {
      errorMessage.value = "Unexpected error occurred.";
      Get.snackbar("Error", errorMessage.value);
    } finally {
      isLoading.value = false;
      _ignoreAuthChange = false;
    }
  }

  // Login existing user
  Future<void> login(String email, String password) async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
      Get.snackbar("Success", "Logged in successfully!");
      Get.offAllNamed('/home'); // Navigate to weather home screen
    } on FirebaseAuthException catch (e) {
      errorMessage.value = e.message ?? 'Login failed';
      Get.snackbar("Error", errorMessage.value);
    } catch (_) {
      errorMessage.value = "Unexpected error occurred.";
      Get.snackbar("Error", errorMessage.value);
    } finally {
      isLoading.value = false;
    }
  }

  // Logout user
  Future<void> logout() async {
    await auth.signOut();
    Get.snackbar("Logged out", "You have been logged out.");
    Get.offAllNamed('/login');
  }
}
