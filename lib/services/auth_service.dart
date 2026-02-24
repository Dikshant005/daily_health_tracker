import 'package:google_sign_in/google_sign_in.dart';
import 'package:daily_health_tracker/models/user_model.dart';

class AuthService {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
  );

  Future<UserModel?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? account = await _googleSignIn.signIn();
      if (account == null) return null;

      return UserModel.fromGoogleSignIn(
        id: account.id,
        displayName: account.displayName ?? 'User',
        email: account.email,
        photoUrl: account.photoUrl,
      );
    } catch (e) {
      print('Google Sign-In error: $e');
      return null;
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
  }

  Future<UserModel?> getCurrentUser() async {
    try {
      final account = await _googleSignIn.signInSilently();
      if (account == null) return null;
      return UserModel.fromGoogleSignIn(
        id: account.id,
        displayName: account.displayName ?? 'User',
        email: account.email,
        photoUrl: account.photoUrl,
      );
    } catch (_) {
      return null;
    }
  }
}
