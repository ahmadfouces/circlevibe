import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_storage/get_storage.dart';
import '../../models/user_model.dart';
import '../interfaces/auth_repository_interface.dart';

class FirebaseAuthRepository implements AuthRepositoryInterface {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final GetStorage _box = GetStorage();

  @override
  Future<UserModel?> login(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (credential.user == null) return null;

      final doc =
          await _db.collection('users').doc(credential.user!.uid).get();
      if (!doc.exists) return null;

      _box.write('isLoggedIn', true);
      _box.write('isGuest', false);

      return UserModel.fromMap(doc.data()!, credential.user!.uid);
    } on FirebaseAuthException catch (e) {
      throw _handleAuthError(e);
    }
  }

  @override
  Future<UserModel?> register(
      String email, String password, String name) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (credential.user == null) return null;

      final user = UserModel(
        id: credential.user!.uid,
        email: email,
        name: name,
        isGuest: false,
        vibeCoins: 0,
        memberStatus: 'Starter',
        favorites: [],
        followedBrands: [],
        createdAt: DateTime.now(),
      );

      await _db
          .collection('users')
          .doc(credential.user!.uid)
          .set(user.toMap());

      _box.write('isLoggedIn', true);
      _box.write('isGuest', false);

      return user;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthError(e);
    }
  }

  @override
  Future<void> logout() async {
    await _auth.signOut();
    _box.write('isLoggedIn', false);
    _box.write('isGuest', false);
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final firebaseUser = _auth.currentUser;
      if (firebaseUser == null) return null;

      if (firebaseUser.isAnonymous) {
        return UserModel(
          id: firebaseUser.uid,
          email: '',
          name: 'Guest',
          isGuest: true,
          vibeCoins: 0,
          memberStatus: 'Starter',
        );
      }

      final doc =
          await _db.collection('users').doc(firebaseUser.uid).get();
      if (!doc.exists) return null;

      return UserModel.fromMap(doc.data()!, firebaseUser.uid);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<UserModel?> loginAsGuest() async {
    try {
      final credential = await _auth.signInAnonymously();
      if (credential.user == null) return null;

      _box.write('isLoggedIn', true);
      _box.write('isGuest', true);

      return UserModel(
        id: credential.user!.uid,
        email: '',
        name: 'Guest',
        isGuest: true,
        vibeCoins: 0,
        memberStatus: 'Starter',
      );
    } on FirebaseAuthException catch (e) {
      throw _handleAuthError(e);
    }
  }

  @override
  Future<void> updateProfile(
      String userId, Map<String, dynamic> data) async {
    try {
      await _db.collection('users').doc(userId).update(data);
    } on FirebaseException catch (e) {
      throw _handleFirestoreError(e);
    }
  }

  @override
  Future<void> sendPasswordReset(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw _handleAuthError(e);
    }
  }

  String _handleAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No account found with this email';
      case 'wrong-password':
        return 'Incorrect password';
      case 'invalid-email':
        return 'Invalid email address';
      case 'email-already-in-use':
        return 'This email is already registered';
      case 'weak-password':
        return 'Password is too weak';
      case 'network-request-failed':
        return 'Check your internet connection';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later';
      default:
        return 'Something went wrong. Please try again.';
    }
  }

  String _handleFirestoreError(FirebaseException e) {
    switch (e.code) {
      case 'permission-denied':
        return "You don't have permission";
      case 'not-found':
        return 'Data not found';
      case 'unavailable':
        return 'Check your internet connection';
      default:
        return 'Something went wrong. Please try again.';
    }
  }
}
