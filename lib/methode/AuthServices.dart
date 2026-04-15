import 'package:firebase_auth/firebase_auth.dart';

class AuthService{
  final FirebaseAuth _auth = FirebaseAuth.instance;
  Future<User?> SignUpMailPass(String email, String password) async {
    try {
      final UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } catch (e) {
      print('Erreur de création de compte : $e');
      return null;
    }
  }
  Future<User?>SignInMailPass (String email, String password) async{
    try{
      final UserCredential userCredential = await _auth.signInWithEmailAndPassword(
          email: email,
          password: password);
      return userCredential.user;
    } catch(e) {
      print("erreur de connexion : $e");
      return null;
    }
  }
  Stream<User?> get userChanges => _auth.userChanges();
  bool isUserLoggedIn () {
    return _auth.currentUser != null;

  }

  String? getUserEmail(User? user) {
    if (user != null) {
      for (final providerProfile in user.providerData) {
        final emailAddress = providerProfile.email;
        if (emailAddress != null) {
          return emailAddress;
        }
      }
    } return null;
  }

  Future<void> sendPasswordResetEmail(String email) async{
    try{
      await _auth.sendPasswordResetEmail(email: email);
      print('rect email send to $email ');
    } on FirebaseException catch (e) {
      if (e.code == 'user-not-found') {
        print('User not found');
      } else if (e.code == 'invalid-email') {
        print('invalid email');
      } else {
        print('try again');
      }
      rethrow;
    } catch (e) {
      print('Erreur generale : $e' );
      rethrow;
    }

  }
  Future<void> SignOut() async{
    await _auth.signOut();
  }

}