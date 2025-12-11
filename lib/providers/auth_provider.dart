import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:career_path_planner/models/user_model.dart';
import 'package:career_path_planner/services/firebase_service.dart';

class AuthProvider extends StateNotifier<AsyncValue<UserModel?>> {
  final FirebaseService _firebaseService;

  AuthProvider(this._firebaseService) : super(const AsyncValue.data(null));

  Future<void> signInWithGoogle() async {
    state = const AsyncValue.loading();
    final result = await _firebaseService.signInWithGoogle();
    state = result;
  }

  Future<void> signOut() async {
    await _firebaseService.signOut();
    state = const AsyncValue.data(null);
  }
}

final authProvider = StateNotifierProvider<AuthProvider, AsyncValue<UserModel?>>((ref) {
  final firebaseService = ref.watch(firebaseServiceProvider);
  return AuthProvider(firebaseService);
});

final authStateProvider = StreamProvider<UserModel?>((ref) {
  final firebaseService = ref.watch(firebaseServiceProvider);
  return firebaseService.authStateChanges;
});