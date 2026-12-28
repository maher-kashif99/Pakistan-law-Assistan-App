import 'dart:convert';

import 'package:crypto/crypto.dart';

import 'package:flutter/material.dart' hide Notification;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/services/local_db.dart';
import '../core/services/ai_legal_service.dart';
import '../core/services/firebase_service.dart';
import '../models/user.dart';
import '../models/lawyer.dart';
import '../models/case.dart';
import '../models/appointment.dart';
import '../models/document.dart';
import '../models/chat.dart';
import '../models/notification.dart';

// ---------------------------------------------------------------------------
// Local Database Provider
// ---------------------------------------------------------------------------

final localDbProvider = Provider<LocalDatabase>((ref) {
  return LocalDatabase();
});

final sharedPrefsProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    'SharedPreferences must be initialized via initSharedPrefs',
  );
});

// ---------------------------------------------------------------------------
// Theme Mode Provider (persisted via SharedPreferences)
// ---------------------------------------------------------------------------

/// Persisted theme mode preference. Defaults to system.
final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>((
  ref,
) {
  return ThemeModeNotifier(ref);
});

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  final Ref ref;
  ThemeModeNotifier(this.ref) : super(ThemeMode.system) {
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final index = prefs.getInt('theme_mode_index');
    if (index != null) {
      state = ThemeMode.values[index];
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('theme_mode_index', mode.index);
  }
}

/// Convenience provider to read the resolved ThemeMode (system -> light/dark).
final themeModeResolvedProvider = Provider<ThemeMode>((ref) {
  return ref.watch(themeModeProvider);
});

// ---------------------------------------------------------------------------
// Auth State (local, offline)
// ---------------------------------------------------------------------------

/// Tracks whether a user is signed in and the current session user id.
final authStateProvider =
    StateNotifierProvider<AuthStateNotifier, AsyncValue<void>>((ref) {
      return AuthStateNotifier(ref);
    });

class AuthStateNotifier extends StateNotifier<AsyncValue<void>> {
  final Ref ref;
  AuthStateNotifier(this.ref) : super(const AsyncValue.data(null)) {
    _restoreSession();
  }

  /// Returns the current user model, or null if not signed in / not loaded.
  User? get currentUser {
    return ref.read(currentUserProvider);
  }

  Future<void> _restoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('law_session');
    if (raw == null) return;
    try {
      final session = jsonDecode(raw) as Map<String, dynamic>;
      final sessionRef = ref.read(sessionProvider);
      sessionRef.addAll(session);
      final userId = session['userId'] as String?;
      if (userId != null) {
        await ref.read(currentUserProvider.notifier).fetchUser(userId);
      }
    } catch (_) {
      // Ignore corrupt session data.
    }
  }

  void clear() {
    state = const AsyncValue.data(null);
  }
}

/// Persisted login session stored on disk (session.json).
final sessionProvider = Provider<Map<String, dynamic>>((ref) {
  return <String, dynamic>{};
});

// ---------------------------------------------------------------------------
// Current User
// ---------------------------------------------------------------------------

final currentUserProvider = StateNotifierProvider<CurrentUserNotifier, User?>((
  ref,
) {
  return CurrentUserNotifier(ref);
});

class CurrentUserNotifier extends StateNotifier<User?> {
  final Ref ref;
  CurrentUserNotifier(this.ref) : super(null);

  LocalDatabase get _db => ref.read(localDbProvider);

  Future<void> fetchUser(String userId) async {
    try {
      final record = await _db.whereSingle(LocalDatabase.users, 'id', userId);
      if (record == null) {
        state = null;
        return;
      }
      state = User.fromJson(record);
    } catch (e) {
      state = null;
    }
  }

  void clear() {
    state = null;
  }

  void updateUser(User user) {
    state = user;
  }

  Future<void> saveUser(User user) async {
    // Preserve credential fields that are not part of the User model,
    // otherwise saving a profile would wipe the stored password.
    final existing = await _db.whereSingle(LocalDatabase.users, 'id', user.id);
    await _db.upsert(LocalDatabase.users, {
      ...?existing,
      ...user.toJson(),
      if (existing?['password'] != null) 'password': existing!['password'],
    });
    state = user;
  }
}

// ---------------------------------------------------------------------------
// Auth (sign in / sign up / sign out / password)
// ---------------------------------------------------------------------------

final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<void>>((
  ref,
) {
  return AuthNotifier(ref);
});

class AuthNotifier extends StateNotifier<AsyncValue<void>> {
  final Ref ref;
  AuthNotifier(this.ref) : super(const AsyncValue.data(null));

  LocalDatabase get _db => ref.read(localDbProvider);

  String _generateId() => DateTime.now().millisecondsSinceEpoch.toString();

  /// Local demo auth only: store a salted SHA-256 hash, never plaintext.
  /// A production app must authenticate against a real backend.
  String _hashPassword(String email, String password) =>
      sha256.convert(utf8.encode('law-assistant:$email:$password')).toString();

  Future<void> signInWithEmail(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      String? firebaseUid;
      if (FirebaseService.available) {
        firebaseUid = await FirebaseService.signIn(email, password);
      }
      final users = await _db.select(LocalDatabase.users);
      var user = users.firstWhere(
        (u) =>
            u['email'] == email &&
            (u['password'] == _hashPassword(email, password) ||
                u['password'] == password), // legacy plaintext, migrated below
        orElse: () => <String, dynamic>{},
      );
      if (user.isEmpty) {
        if (firebaseUid == null) {
          throw Exception('Invalid email or password.');
        }
        // First sign-in on this device with an existing Firebase account:
        // create the local mirror record the UI/router use.
        final mirror = User(
          id: firebaseUid,
          email: email,
          fullName: email.split('@').first,
          phoneNumber: '',
          role: UserRole.customer,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        await _db.insert(LocalDatabase.users, {
          ...mirror.toJson(),
          'password': _hashPassword(email, password),
        });
        user = {...mirror.toJson(), 'id': firebaseUid};
      }

      if (user['password'] == password) {
        await _db.update(LocalDatabase.users, user['id'] as String, {
          'password': _hashPassword(email, password),
        });
      }

      // Persist session.
      final sessionRef = ref.read(sessionProvider);
      sessionRef['userId'] = user['id'];
      sessionRef['email'] = email;
      await _writeSession(sessionRef);

      await ref.read(currentUserProvider.notifier).fetchUser(user['id']);
      state = const AsyncValue.data(null);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  /// Continue with Google. Existing local/Firestore profile keeps its role
  /// (customer or lawyer); a brand-new Google user starts as a customer and
  /// can register as a lawyer from the sign-up screen instead.
  /// Returns false if the user cancelled the Google account picker.
  Future<bool> signInWithGoogle() async {
    state = const AsyncValue.loading();
    try {
      final google = await FirebaseService.signInWithGoogle();
      if (google == null) {
        state = const AsyncValue.data(null);
        return false;
      }
      final uid = google['uid'] as String;
      final email = google['email'] as String;
      final name = (google['name'] as String).isNotEmpty
          ? google['name'] as String
          : email.split('@').first;

      final users = await _db.select(LocalDatabase.users);
      var user = users.firstWhere(
        (u) => u['id'] == uid || u['email'] == email,
        orElse: () => <String, dynamic>{},
      );

      if (user.isEmpty) {
        // Respect an existing Firestore profile (role/status) if present.
        final profile = await FirebaseService.fetchUserProfile(uid);
        final isLawyer = profile?['role'] == 'lawyer';
        final mirror = User(
          id: uid,
          email: email,
          fullName: (profile?['name'] as String?) ?? name,
          phoneNumber: (profile?['phone'] as String?) ?? '',
          role: isLawyer ? UserRole.lawyer : UserRole.customer,
          city: profile?['city'] as String?,
          specialization: profile?['specialization'] as String?,
          yearsOfExperience: (profile?['experience'] as num?)?.toInt(),
          consultationFee: (profile?['fee'] as num?)?.toDouble(),
          barCouncilNumber: profile?['licenseNo'] as String?,
          bio: profile?['bio'] as String?,
          profileImageUrl: google['photoUrl'] as String?,
          isVerified: profile?['isVerified'] == true,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        final status =
            (profile?['status'] as String?) ??
            (isLawyer ? 'pending' : 'approved');
        await _db.insert(LocalDatabase.users, {
          ...mirror.toJson(),
          'password': '',
          'status': status,
        });
        if (profile == null) {
          await FirebaseService.saveUserProfile(uid, {
            'role': 'customer',
            'name': name,
            'email': email,
            'phone': '',
            'status': 'approved',
            'provider': 'google',
            'createdAt': DateTime.now().toIso8601String(),
          });
        }
        user = {...mirror.toJson(), 'id': uid};
      }

      final sessionRef = ref.read(sessionProvider);
      sessionRef['userId'] = user['id'];
      sessionRef['email'] = email;
      await _writeSession(sessionRef);

      await ref.read(currentUserProvider.notifier).fetchUser(user['id']);
      state = const AsyncValue.data(null);
      return true;
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  Future<void> _writeSession(Map<String, dynamic> session) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('law_session', jsonEncode(session));
  }

  Future<void> signUpWithEmail(
    String email,
    String password,
    String fullName,
    String phoneNumber,
    UserRole role, {
    String? barCouncilNumber,
    String? specialization,
    String? city,
    int? yearsOfExperience,
    double? consultationFee,
    String? bio,
  }) async {
    state = const AsyncValue.loading();
    try {
      final users = await _db.select(LocalDatabase.users);
      if (users.any((u) => u['email'] == email)) {
        throw Exception('An account with this email already exists.');
      }

      final userId = FirebaseService.available
          ? await FirebaseService.signUp(email, password)
          : _generateId();

      final user = User(
        id: userId,
        email: email,
        fullName: fullName,
        phoneNumber: phoneNumber,
        role: role,
        city: city,
        barCouncilNumber: barCouncilNumber,
        specialization: specialization,
        yearsOfExperience: yearsOfExperience,
        consultationFee: consultationFee,
        bio: bio,
        isVerified: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await _db.insert(LocalDatabase.users, {
        ...user.toJson(),
        'password': _hashPassword(email, password),
        'status': role == UserRole.lawyer ? 'pending' : 'approved',
      });

      // Create lawyer record if applicable.
      if (role == UserRole.lawyer) {
        await _db.insert(LocalDatabase.lawyers, {
          'id': userId,
          'user': user.toJson(),
          'specialization': specialization ?? '',
          'yearsOfExperience': yearsOfExperience ?? 0,
          'consultationFee': consultationFee ?? 0.0,
          'rating': 0.0,
          'reviewCount': 0,
          'isVerified': false,
          'isAvailable': true,
          'city': city,
          'bio': bio,
          'status': 'pending',
        });
      }

      await FirebaseService.saveUserProfile(userId, {
        'role': role == UserRole.lawyer ? 'lawyer' : 'customer',
        'name': fullName,
        'email': email,
        'phone': phoneNumber,
        'city': city,
        'status': role == UserRole.lawyer ? 'pending' : 'approved',
        if (role == UserRole.lawyer) ...{
          'specialization': specialization,
          'experience': yearsOfExperience,
          'fee': consultationFee,
          'licenseNo': barCouncilNumber,
          'bio': bio,
          'rating': 0.0,
          'isVerified': false,
          'isAvailable': true,
        },
        'createdAt': DateTime.now().toIso8601String(),
      });

      // Persist session.
      final sessionRef = ref.read(sessionProvider);
      sessionRef['userId'] = userId;
      sessionRef['email'] = email;
      await _writeSession(sessionRef);

      await ref.read(currentUserProvider.notifier).fetchUser(userId);
      state = const AsyncValue.data(null);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  /// Lawyer availability toggle: local record + Firestore mirror.
  Future<void> setAvailability(bool available) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    final lawyers = await _db.whereSingle(LocalDatabase.lawyers, 'id', user.id);
    if (lawyers != null) {
      await _db.upsert(LocalDatabase.lawyers, {
        ...lawyers,
        'isAvailable': available,
      });
    }
    await FirebaseService.saveUserProfile(user.id, {'isAvailable': available});
  }

  Future<void> signOut() async {
    await FirebaseService.signOut();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('law_session');
    ref.read(sessionProvider).clear();
    ref.read(currentUserProvider.notifier).clear();
    state = const AsyncValue.data(null);
  }

  Future<void> resetPassword(String email) async {
    if (FirebaseService.available) {
      await FirebaseService.sendPasswordReset(email);
      return;
    }
    final users = await _db.select(LocalDatabase.users);
    if (!users.any((u) => u['email'] == email)) {
      throw Exception('No account found for this email.');
    }
    throw Exception(
      'Demo mode: password reset email needs Firebase. Use a demo account or create a new account.',
    );
  }

  /// Seed demo customer + lawyer so both roles can be tested offline.
  /// Only used when Firebase is not configured.
  Future<void> ensureDemoAccounts() async {
    if (FirebaseService.available) return;
    final users = await _db.select(LocalDatabase.users);
    Future<void> seed(
      User user,
      String password, {
      bool lawyerRecord = false,
    }) async {
      if (users.any((u) => u['email'] == user.email)) return;
      await _db.insert(LocalDatabase.users, {
        ...user.toJson(),
        'password': _hashPassword(user.email, password),
        'status': 'approved',
      });
      if (lawyerRecord) {
        await _db.insert(LocalDatabase.lawyers, {
          'id': user.id,
          'user': user.toJson(),
          'specialization': user.specialization ?? 'Family Law',
          'yearsOfExperience': user.yearsOfExperience ?? 10,
          'consultationFee': user.consultationFee ?? 5000.0,
          'rating': 4.8,
          'reviewCount': 42,
          'isVerified': true,
          'isAvailable': true,
          'city': user.city,
          'bio': user.bio,
          'status': 'approved',
        });
      }
    }

    await seed(
      User(
        id: 'demo_customer',
        email: 'customer@demo.pk',
        fullName: 'Demo Customer',
        phoneNumber: '+923001111111',
        role: UserRole.customer,
        city: 'Lahore',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      'Demo1234',
    );
    await seed(
      User(
        id: 'demo_lawyer',
        email: 'lawyer@demo.pk',
        fullName: 'Demo Lawyer',
        phoneNumber: '+923002222222',
        role: UserRole.lawyer,
        city: 'Lahore',
        specialization: 'Family Law',
        yearsOfExperience: 10,
        consultationFee: 5000,
        barCouncilNumber: 'DEMO-001',
        bio: 'Demo lawyer account for testing the lawyer portal.',
        isVerified: true,
        rating: 4.8,
        reviewCount: 42,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      'Demo1234',
      lawyerRecord: true,
    );
  }

  Future<void> updatePassword(String newPassword) async {
    final user = ref.read(currentUserProvider);
    if (user == null) throw Exception('No user signed in.');
    await _db.update(LocalDatabase.users, user.id, {
      'password': _hashPassword(user.email, newPassword),
    });
  }
}

// ---------------------------------------------------------------------------
// Lawyer Providers
// ---------------------------------------------------------------------------

final lawyerSearchProvider =
    StateNotifierProvider<LawyerSearchNotifier, AsyncValue<List<Lawyer>>>((
      ref,
    ) {
      return LawyerSearchNotifier(ref);
    });

class LawyerSearchNotifier extends StateNotifier<AsyncValue<List<Lawyer>>> {
  final Ref ref;
  LawyerSearchNotifier(this.ref) : super(const AsyncValue.data([]));

  LocalDatabase get _db => ref.read(localDbProvider);

  Future<void> search({
    String? query,
    String? city,
    String? specialization,
    int? minExperience,
    double? minRating,
    double? minFee,
    double? maxFee,
    String? sortBy = 'rating',
    bool sortAscending = false,
  }) async {
    state = const AsyncValue.loading();
    try {
      final records = await _db.select(LocalDatabase.lawyers);
      List<Map<String, dynamic>> filtered = records.where((r) {
        final isVerified = r['isVerified'] == true;
        if (!isVerified) return false;
        if (city != null && city.isNotEmpty && r['city'] != city) return false;
        if (specialization != null &&
            specialization.isNotEmpty &&
            (r['specialization'] ?? '').toString().toLowerCase().contains(
                  specialization.toLowerCase(),
                ) ==
                false) {
          return false;
        }
        if (minExperience != null &&
            (r['yearsOfExperience'] as int? ?? 0) < minExperience) {
          return false;
        }
        if (minRating != null && (r['rating'] as num? ?? 0) < minRating) {
          return false;
        }
        if (minFee != null && (r['consultationFee'] as num? ?? 0) < minFee) {
          return false;
        }
        if (maxFee != null && (r['consultationFee'] as num? ?? 0) > maxFee) {
          return false;
        }
        if (query != null && query.isNotEmpty) {
          final q = query.toLowerCase();
          final name = ((r['user'] as Map?)?['fullName'] as String? ?? '')
              .toLowerCase();
          final spec = (r['specialization'] as String? ?? '').toLowerCase();
          if (!name.contains(q) && !spec.contains(q)) return false;
        }
        return true;
      }).toList();

      // Sort
      final ascending = sortAscending;
      switch (sortBy) {
        case 'rating':
          filtered.sort((a, b) {
            final av = (a['rating'] as num? ?? 0);
            final bv = (b['rating'] as num? ?? 0);
            return ascending ? av.compareTo(bv) : bv.compareTo(av);
          });
          break;
        case 'fee':
          filtered.sort((a, b) {
            final av = (a['consultation_fee'] as num? ?? 0);
            final bv = (b['consultation_fee'] as num? ?? 0);
            return ascending ? av.compareTo(bv) : bv.compareTo(av);
          });
          break;
        case 'experience':
          filtered.sort((a, b) {
            final av = (a['years_of_experience'] as int? ?? 0);
            final bv = (b['years_of_experience'] as int? ?? 0);
            return ascending ? av.compareTo(bv) : bv.compareTo(av);
          });
          break;
        default:
          filtered.sort((a, b) {
            final av = (a['rating'] as num? ?? 0);
            final bv = (b['rating'] as num? ?? 0);
            return bv.compareTo(av);
          });
      }

      final lawyers = filtered
          .take(20)
          .map((json) => Lawyer.fromJson(json))
          .toList();
      state = AsyncValue.data(lawyers);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  void clear() {
    state = const AsyncValue.data([]);
  }
}

final lawyerDetailProvider = FutureProvider.family<Lawyer, String>((
  ref,
  lawyerId,
) async {
  final db = ref.read(localDbProvider);
  final record = await db.whereSingle(LocalDatabase.lawyers, 'id', lawyerId);
  if (record == null) throw Exception('Lawyer not found.');
  return Lawyer.fromJson(record);
});

// ---------------------------------------------------------------------------
// Case Providers
// ---------------------------------------------------------------------------

final userCasesProvider =
    StateNotifierProvider<UserCasesNotifier, AsyncValue<List<Case>>>((ref) {
      return UserCasesNotifier(ref);
    });

class UserCasesNotifier extends StateNotifier<AsyncValue<List<Case>>> {
  final Ref ref;
  UserCasesNotifier(this.ref) : super(const AsyncValue.data([]));

  LocalDatabase get _db => ref.read(localDbProvider);

  Future<void> fetchCases({String? status}) async {
    state = const AsyncValue.loading();
    final user = ref.read(currentUserProvider);
    if (user == null) {
      state = const AsyncValue.data([]);
      return;
    }

    try {
      final records = await _db.where(LocalDatabase.cases, 'clientId', user.id);
      List<Map<String, dynamic>> filtered = records;
      if (status != null) {
        filtered = records.where((r) => r['status'] == status).toList();
      }
      // Sort by createdAt descending
      filtered.sort((a, b) {
        final ad = a['createdAt'] as String? ?? '';
        final bd = b['createdAt'] as String? ?? '';
        return bd.compareTo(ad);
      });
      final cases = filtered.map((json) => Case.fromJson(json)).toList();
      state = AsyncValue.data(cases);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> createCase(Case newCase) async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    try {
      final caseData = newCase.toJson();
      caseData['clientId'] = user.id;
      caseData['id'] =
          caseData['id'] ?? DateTime.now().millisecondsSinceEpoch.toString();
      await _db.insert(LocalDatabase.cases, caseData);
      await fetchCases();
    } catch (e) {
      // Handle error
    }
  }

  Future<void> updateCase(String caseId, Map<String, dynamic> updates) async {
    await _db.update(LocalDatabase.cases, caseId, updates);
    await fetchCases();
  }
}

// ---------------------------------------------------------------------------
// Appointment Providers
// ---------------------------------------------------------------------------

final userAppointmentsProvider =
    StateNotifierProvider<
      UserAppointmentsNotifier,
      AsyncValue<List<Appointment>>
    >((ref) {
      return UserAppointmentsNotifier(ref);
    });

class UserAppointmentsNotifier
    extends StateNotifier<AsyncValue<List<Appointment>>> {
  final Ref ref;
  UserAppointmentsNotifier(this.ref) : super(const AsyncValue.data([]));

  LocalDatabase get _db => ref.read(localDbProvider);

  Future<void> fetchAppointments({AppointmentStatus? status}) async {
    state = const AsyncValue.loading();
    final user = ref.read(currentUserProvider);
    if (user == null) {
      state = const AsyncValue.data([]);
      return;
    }

    try {
      final records = await _db.where(
        LocalDatabase.appointments,
        'clientId',
        user.id,
      );
      List<Map<String, dynamic>> filtered = records;
      if (status != null) {
        filtered = records.where((r) => r['status'] == status.name).toList();
      }
      filtered.sort((a, b) {
        final ad = a['scheduledAt'] as String? ?? '';
        final bd = b['scheduledAt'] as String? ?? '';
        return ad.compareTo(bd);
      });
      final appointments = filtered
          .map((json) => Appointment.fromJson(json))
          .toList();
      state = AsyncValue.data(appointments);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> createAppointment(Appointment appointment) async {
    await _db.insert(LocalDatabase.appointments, appointment.toJson());
    await FirebaseService.saveAppointment(appointment.toJson());
    await fetchAppointments();
  }

  Future<void> updateAppointment(
    String appointmentId,
    Map<String, dynamic> updates,
  ) async {
    await _db.update(LocalDatabase.appointments, appointmentId, updates);
    await fetchAppointments();
  }

  /// Appointments booked with the signed-in lawyer (lawyer portal).
  Future<List<Appointment>> fetchLawyerAppointments() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return [];
    final records = await _db.where(
      LocalDatabase.appointments,
      'lawyerId',
      user.id,
    );
    // Demo/sample bookings use sample lawyer ids; show those to demo lawyer.
    final all = user.id == 'demo_lawyer'
        ? await _db.select(LocalDatabase.appointments)
        : records;
    final list = all.map((j) => Appointment.fromJson(j)).toList()
      ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
    return list;
  }

  Future<void> setAppointmentStatus(
    String appointmentId,
    AppointmentStatus status,
  ) async {
    await updateAppointment(appointmentId, {'status': status.name});
    await FirebaseService.updateAppointmentStatus(appointmentId, status.name);
  }

  Future<void> cancelAppointment(String appointmentId, String reason) async {
    await updateAppointment(appointmentId, {
      'status': AppointmentStatus.cancelled.name,
      'cancelledAt': DateTime.now().toIso8601String(),
      'cancellationReason': reason,
    });
  }
}

// ---------------------------------------------------------------------------
// Document Providers
// ---------------------------------------------------------------------------

final userDocumentsProvider =
    StateNotifierProvider<
      UserDocumentsNotifier,
      AsyncValue<List<LegalDocument>>
    >((ref) {
      return UserDocumentsNotifier(ref);
    });

class UserDocumentsNotifier
    extends StateNotifier<AsyncValue<List<LegalDocument>>> {
  final Ref ref;
  UserDocumentsNotifier(this.ref) : super(const AsyncValue.data([]));

  LocalDatabase get _db => ref.read(localDbProvider);

  Future<void> fetchDocuments() async {
    state = const AsyncValue.loading();
    final user = ref.read(currentUserProvider);
    if (user == null) {
      state = const AsyncValue.data([]);
      return;
    }

    try {
      final records = await _db.where(
        LocalDatabase.documents,
        'userId',
        user.id,
      );
      records.sort((a, b) {
        final ad = a['createdAt'] as String? ?? '';
        final bd = b['createdAt'] as String? ?? '';
        return bd.compareTo(ad);
      });
      final documents = records
          .map((json) => LegalDocument.fromJson(json))
          .toList();
      state = AsyncValue.data(documents);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> saveDocument(LegalDocument document) async {
    await _db.upsert(LocalDatabase.documents, document.toJson());
    await FirebaseService.saveDocumentMetadata(document.toJson());
    await fetchDocuments();
  }

  Future<void> deleteDocument(String documentId) async {
    await _db.delete(LocalDatabase.documents, documentId);
    await fetchDocuments();
  }
}

// ---------------------------------------------------------------------------
// Chat Providers
// ---------------------------------------------------------------------------

final conversationsProvider =
    StateNotifierProvider<
      ConversationsNotifier,
      AsyncValue<List<Conversation>>
    >((ref) {
      return ConversationsNotifier(ref);
    });

class ConversationsNotifier
    extends StateNotifier<AsyncValue<List<Conversation>>> {
  final Ref ref;
  ConversationsNotifier(this.ref) : super(const AsyncValue.data([]));

  LocalDatabase get _db => ref.read(localDbProvider);

  Future<void> fetchConversations() async {
    state = const AsyncValue.loading();
    final user = ref.read(currentUserProvider);
    if (user == null) {
      state = const AsyncValue.data([]);
      return;
    }

    try {
      final records = await _db.whereContains(
        LocalDatabase.conversations,
        'participantIds',
        user.id,
      );
      records.sort((a, b) {
        final ad = a['updatedAt'] as String? ?? '';
        final bd = b['updatedAt'] as String? ?? '';
        return bd.compareTo(ad);
      });
      final conversations = records
          .map((json) => Conversation.fromJson(json))
          .toList();
      state = AsyncValue.data(conversations);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Stream<List<ChatMessage>> watchMessages(String conversationId) async* {
    // Local DB polling-based stream: re-read every second while listening.
    await for (final _ in Stream.periodic(const Duration(seconds: 1))) {
      final records = await _db.where(
        LocalDatabase.chatMessages,
        'conversationId',
        conversationId,
      );
      records.sort((a, b) {
        final ad = a['sent_at'] as String? ?? '';
        final bd = b['sent_at'] as String? ?? '';
        return ad.compareTo(bd);
      });
      yield records.map((json) => ChatMessage.fromJson(json)).toList();
    }
  }
}

// ---------------------------------------------------------------------------
// Notification Providers
// ---------------------------------------------------------------------------

final notificationsProvider =
    StateNotifierProvider<
      NotificationsNotifier,
      AsyncValue<List<Notification>>
    >((ref) {
      return NotificationsNotifier(ref);
    });

class NotificationsNotifier
    extends StateNotifier<AsyncValue<List<Notification>>> {
  final Ref ref;
  NotificationsNotifier(this.ref) : super(const AsyncValue.data([]));

  LocalDatabase get _db => ref.read(localDbProvider);

  Future<void> fetchNotifications({bool unreadOnly = false}) async {
    state = const AsyncValue.loading();
    final user = ref.read(currentUserProvider);
    if (user == null) {
      state = const AsyncValue.data([]);
      return;
    }

    try {
      final records = await _db.where(
        LocalDatabase.notifications,
        'userId',
        user.id,
      );
      List<Map<String, dynamic>> filtered = records;
      if (unreadOnly) {
        filtered = records.where((r) => r['isRead'] == false).toList();
      }
      filtered.sort((a, b) {
        final ad = a['createdAt'] as String? ?? '';
        final bd = b['createdAt'] as String? ?? '';
        return bd.compareTo(ad);
      });
      filtered = filtered.take(50).toList();
      final notifications = filtered
          .map((json) => Notification.fromJson(json))
          .toList();
      state = AsyncValue.data(notifications);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> markAsRead(String notificationId) async {
    await _db.update(LocalDatabase.notifications, notificationId, {
      'isRead': true,
      'readAt': DateTime.now().toIso8601String(),
    });
    state = AsyncValue.data(
      state.value
              ?.map(
                (n) => n.id == notificationId
                    ? n.copyWith(isRead: true, readAt: DateTime.now())
                    : n,
              )
              .toList() ??
          [],
    );
  }

  Future<void> markAllAsRead() async {
    final user = ref.read(currentUserProvider);
    if (user == null) return;

    final records = await _db.where(
      LocalDatabase.notifications,
      'user_id',
      user.id,
    );
    for (final r in records) {
      if (r['isRead'] == false) {
        await _db.update(LocalDatabase.notifications, r['id'], {
          'isRead': true,
          'readAt': DateTime.now().toIso8601String(),
        });
      }
    }

    state = AsyncValue.data(
      state.value
              ?.map((n) => n.copyWith(isRead: true, readAt: DateTime.now()))
              .toList() ??
          [],
    );
  }

  int get unreadCount {
    return state.value?.where((n) => !n.isRead).length ?? 0;
  }
}

// ============================================================================
// AI Legal Assistant — Qwen2.5-Coder-1.5B Pakistan-law LoRA model
// ============================================================================

/// Model configuration. Point `inferenceEndpoint` at your Qwen + LoRA
/// inference server (or set the LAW_MODEL_ENDPOINT env var). Leave empty to
/// use the built-in keyword fallback.
final aiLegalModelConfigProvider = Provider<AiLegalModelConfig>((ref) {
  return const AiLegalModelConfig(
    baseModel: 'pakistan-law-assistant',
    adapterAssetPath: 'assets/models/law_qa_lora/adapter_config.json',
    chatTemplateAssetPath: 'assets/models/law_qa_lora/chat_template.jinja',
    inferenceEndpoint: String.fromEnvironment(
      'LAW_MODEL_ENDPOINT',
      defaultValue: '',
    ),
    enabled: true,
  );
});

/// The AI legal assistant service instance.
final aiLegalServiceProvider = Provider<AiLegalService>((ref) {
  final config = ref.watch(aiLegalModelConfigProvider);
  return AiLegalService(config);
});
