import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {


  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  bool _initialized = false;

  /// لازم تتنادى مرة واحدة (في main() أو قبل أول استخدام)
  Future<void> init() async {
    if (_initialized) return;
    await _googleSignIn.initialize(
      serverClientId:
          "308526520141-6788eomr6n6vnuqflsgkh1hgfav0ki2m.apps.googleusercontent.com",
    );
    _initialized = true;
  }

  /// بترجع null لو اليوزر لغى
  Future<String?> getIdToken() async {
    await init();

    try {
      final account = await _googleSignIn.authenticate();
      final auth = account.authentication; // في v7 مش async
      return auth.idToken;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return null; // اليوزر لغى
      }
      rethrow;
    }
  }

  Future<void> signOut() async {
    await init();
    await _googleSignIn.signOut();
  }
}
