import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  bool inInitialize = false;

  Future<void> initSignIn() async {
    if (!inInitialize) {
      await _googleSignIn.initialize(
        serverClientId:
            "783805135401-us8va02io3814cv6dn133b8rads79h7d.apps.googleusercontent.com",
      );
    }
    inInitialize = true;
  }

  User? getCurrentUser() {
    return _firebaseAuth.currentUser;
  }

  Future<UserCredential> login(String email, String password) async {
    try {
      UserCredential userCredential = await _firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);
      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.code);
    }
  }

  Future<UserCredential> register(String email, String password) async {
    try {
      UserCredential userCredential = await _firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.code);
    }
  }

  // google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      initSignIn();
      final GoogleSignInAccount gUser = await _googleSignIn.authenticate();
      final idToken = gUser.authentication.idToken;
      final authorizationClient = gUser.authorizationClient;
      GoogleSignInClientAuthorization? authorization = await authorizationClient
          .authorizationForScopes(['email', 'profile']);
      final accessToken = authorization?.accessToken;
      if (accessToken == null) {
        final authorization2 = await authorizationClient.authorizationForScopes(
          ['email', 'profile'],
        );
        if (authorization2?.accessToken == null) {
          throw FirebaseAuthException(
            code: "Error",
            message: "Error sign in google",
          );
        }
        authorization = authorization2;
      }
      final credential = GoogleAuthProvider.credential(
        accessToken: accessToken,
        idToken: idToken,
      );
      return await _firebaseAuth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      print("Lỗi đăng nhập bằng google");
      throw Exception(e.code);
    }
  }

  Future<void> logout() async {
    return await _firebaseAuth.signOut();
  }
}
