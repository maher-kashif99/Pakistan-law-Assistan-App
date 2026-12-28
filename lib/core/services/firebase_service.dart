import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Firebase integration (Auth + Cloud Firestore).
///
/// Setup is completed by dropping the real `google-services.json` from the
/// Firebase console into `android/app/` (the Gradle plugin is already wired
/// conditionally in `android/app/build.gradle.kts`). Until that file exists,
/// [init] fails gracefully, [available] stays false, and the app runs in
/// local/demo mode. It must never crash on startup without Firebase config.
///
/// Access control is enforced by Firestore Security Rules, not by this class.
class FirebaseService {
  FirebaseService._();

  /// Fields that must never be stored in Firestore.
  static const Set<String> _secretFields = {
    'password',
    'password_hash',
    'passwordHash',
    'salt',
    'otp',
  };

  static bool _available = false;
  static bool get available => _available;

  static Future<bool> init() async {
    try {
      await Firebase.initializeApp();
      _available = true;
    } catch (e) {
      _log('init', e);
      _available = false;
    }
    return _available;
  }

  static fb.FirebaseAuth get _auth => fb.FirebaseAuth.instance;
  static FirebaseFirestore get _db => FirebaseFirestore.instance;

  static String? get currentUid => _available ? _auth.currentUser?.uid : null;

  /// Throws a readable [Exception] on auth failure. Call only if [available].
  static Future<String> signIn(String email, String password) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return cred.user!.uid;
    } on fb.FirebaseAuthException catch (e) {
      throw Exception(_readable(e));
    }
  }

  /// Throws a readable [Exception] on auth failure. Call only if [available].
  static Future<String> signUp(String email, String password) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return cred.user!.uid;
    } on fb.FirebaseAuthException catch (e) {
      throw Exception(_readable(e));
    }
  }

  /// Google sign-in via Firebase Auth. Returns null if the user cancels
  /// the account picker. Throws a readable [Exception] on failure.
  /// Requires Google enabled in Firebase Console -> Authentication and the
  /// app signing SHA-1 registered in Project settings.
  static Future<Map<String, dynamic>?> signInWithGoogle() async {
    if (!_available) {
      throw Exception(
        'Google sign-in needs Firebase. Check your connection and try again.',
      );
    }
    try {
      final googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return null; // user cancelled
      final googleAuth = await googleUser.authentication;
      final credential = fb.GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      final cred = await _auth.signInWithCredential(credential);
      final user = cred.user!;
      return {
        'uid': user.uid,
        'email': user.email ?? googleUser.email,
        'name': user.displayName ?? googleUser.displayName ?? '',
        'photoUrl': user.photoURL ?? googleUser.photoUrl,
        'isNewUser': cred.additionalUserInfo?.isNewUser ?? false,
      };
    } on fb.FirebaseAuthException catch (e) {
      throw Exception(_readable(e));
    } catch (e) {
      _log('signInWithGoogle', e);
      final msg = e.toString();
      if (msg.contains('ApiException: 10') || msg.contains('DEVELOPER_ERROR')) {
        throw Exception(
          'Google sign-in is not configured for this build yet (SHA-1 fingerprint missing in Firebase).',
        );
      }
      throw Exception(
        'Google sign-in failed. Check your connection and try again.',
      );
    }
  }

  /// The signed-in user's Firestore profile, or null if none/unavailable.
  static Future<Map<String, dynamic>?> fetchUserProfile(String uid) async {
    if (!_available) return null;
    try {
      final doc = await _db.collection('users').doc(uid).get();
      return doc.exists ? doc.data() : null;
    } catch (e) {
      _log('fetchUserProfile', e);
      return null;
    }
  }

  static Future<bool> sendEmailVerification() async {
    if (currentUid == null) return false;
    try {
      await _auth.currentUser!.sendEmailVerification();
      return true;
    } catch (e) {
      _log('sendEmailVerification', e);
      return false;
    }
  }

  static Future<void> sendPasswordReset(String email) async {
    if (!_available) {
      throw Exception(
        'Password reset email needs Firebase. In demo mode, use the demo accounts or create a new account.',
      );
    }
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on fb.FirebaseAuthException catch (e) {
      // Do not reveal whether an email address is registered.
      if (e.code == 'user-not-found') return;
      throw Exception(_readable(e));
    }
  }

  /// Approved lawyer profiles from Firestore (empty if unavailable).
  static Future<List<Map<String, dynamic>>> approvedLawyers() async {
    if (!_available) return [];
    try {
      final snap = await _db
          .collection('users')
          .where('role', isEqualTo: 'lawyer')
          .where('status', isEqualTo: 'approved')
          .limit(100)
          .get();
      return snap.docs.map((d) => {...d.data(), 'id': d.id}).toList();
    } catch (e) {
      _log('approvedLawyers', e);
      return [];
    }
  }

  static Future<bool> updateAppointmentStatus(
    String appointmentDocId,
    String status,
  ) {
    return _write('updateAppointmentStatus', (uid) {
      return _db.collection('appointments').doc(appointmentDocId).update({
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    });
  }

  static Future<void> signOut() async {
    if (!_available) return;
    try {
      await GoogleSignIn().signOut();
    } catch (e) {
      _log('googleSignOut', e);
    }
    try {
      await _auth.signOut();
    } catch (e) {
      _log('signOut', e);
    }
  }

  static String _readable(fb.FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'That email address is not valid.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Invalid email or password.';
      case 'email-already-in-use':
        return 'An account with this email already exists.';
      case 'weak-password':
        return 'Password is too weak. Use at least 8 characters.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'network-request-failed':
        return 'Network error. Check your connection and try again.';
      case 'operation-not-allowed':
        return 'Email/password sign-in is not enabled in Firebase yet.';
      default:
        _log('auth', e);
        return 'Authentication failed. Please try again.';
    }
  }

  // --- Firestore mirrors (best-effort; local DB remains the UI source) ---

  static Future<bool> saveUserProfile(
    String uid,
    Map<String, dynamic> profile,
  ) async {
    if (uid != currentUid) return false;

    final safeProfile = Map<String, dynamic>.of(profile)
      ..removeWhere((key, _) => _secretFields.contains(key));

    return _write('saveUserProfile', (_) {
      return _db.collection('users').doc(uid).set({
        ...safeProfile,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    });
  }

  static Future<bool> saveAppointment(Map<String, dynamic> data) {
    return _write('saveAppointment', (uid) {
      final appointments = _db.collection('appointments');
      final id = data['id']?.toString();
      final ref = id == null ? appointments.doc() : appointments.doc(id);

      return ref.set({
        ...data,
        'customerId': data['clientId'] ?? uid,
        'ownerUid': uid,
        'createdAt': data['createdAt'] ?? FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    });
  }

  static Future<bool> saveChatMessage(String role, String content) {
    return _write('saveChatMessage', (uid) {
      return _db.collection('users').doc(uid).collection('chat_history').add({
        'role': role,
        'content': content,
        'createdAt': FieldValue.serverTimestamp(),
      });
    });
  }

  static Future<bool> saveDocumentMetadata(Map<String, dynamic> data) {
    return _write('saveDocumentMetadata', (uid) {
      return _db.collection('users').doc(uid).collection('documents').add({
        ...data,
        'createdAt': FieldValue.serverTimestamp(),
      });
    });
  }

  /// Runs a write for the signed-in user and reports whether it succeeded.
  static Future<bool> _write(
    String action,
    Future<Object?> Function(String uid) write,
  ) async {
    final uid = currentUid;
    if (uid == null) return false;
    try {
      await write(uid);
      return true;
    } catch (e) {
      _log(action, e);
      return false;
    }
  }

  static void _log(String action, Object error) {
    if (kDebugMode) debugPrint('FirebaseService.$action failed: $error');
  }
}
