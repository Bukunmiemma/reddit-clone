import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reddit_clone/theme/feautures/auth/repository/auth_repository.dart';

// Provider will allow us to use this authController class
final authControllerProvider = Provider(
  (ref) => AuthController(authRepository: ref.read(authRepositoryProvider)),
);

class AuthController {
  final AuthRepository _authRepository;
  AuthController({required AuthRepository authRepository})
    : _authRepository = authRepository;
  void signInWithGoogle() {
    _authRepository.signInWithGoogle();
  }
}
