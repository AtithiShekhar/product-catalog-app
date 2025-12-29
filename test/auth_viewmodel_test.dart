import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:product_catalog_app/data/models/user.dart';
import 'package:product_catalog_app/data/repositories/auth_repository.dart';
import 'package:product_catalog_app/presentation/viewmodels/auth_viewmodel.dart';

import 'auth_viewmodel_test.mocks.dart';

@GenerateMocks([AuthRepository])
void main() {
  late AuthViewModel authViewModel;
  late MockAuthRepository mockAuthRepository;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    authViewModel = AuthViewModel(mockAuthRepository);
  });

  group('AuthViewModel Tests', () {
    test('initial state should be initial', () {
      expect(authViewModel.state, AuthState.initial);
      expect(authViewModel.user, isNull);
      expect(authViewModel.isAuthenticated, isFalse);
    });

    test('login with valid credentials should succeed', () async {
      // Arrange
      const email = 'test@test.com';
      const password = 'password123';
      const mockUser = User(email: email, token: 'mock_token');

      when(mockAuthRepository.login(email, password))
          .thenAnswer((_) async => mockUser);

      // Act
      final result = await authViewModel.login(email, password);

      // Assert
      expect(result, isTrue);
      expect(authViewModel.state, AuthState.authenticated);
      expect(authViewModel.user, mockUser);
      expect(authViewModel.isAuthenticated, isTrue);
      verify(mockAuthRepository.login(email, password)).called(1);
    });

    test('login with invalid credentials should fail', () async {
      // Arrange
      const email = 'wrong@test.com';
      const password = 'wrongpassword';

      when(mockAuthRepository.login(email, password))
          .thenThrow(Exception('Invalid credentials'));

      // Act
      final result = await authViewModel.login(email, password);

      // Assert
      expect(result, isFalse);
      expect(authViewModel.state, AuthState.error);
      expect(authViewModel.errorMessage, isNotNull);
      expect(authViewModel.isAuthenticated, isFalse);
      verify(mockAuthRepository.login(email, password)).called(1);
    });

    test('logout should clear user and update state', () async {
      // Arrange
      when(mockAuthRepository.logout()).thenAnswer((_) async => {});

      // Act
      await authViewModel.logout();

      // Assert
      expect(authViewModel.state, AuthState.unauthenticated);
      expect(authViewModel.user, isNull);
      verify(mockAuthRepository.logout()).called(1);
    });

    test('checkAuthStatus when logged in should authenticate', () async {
      // Arrange
      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => true);
      when(mockAuthRepository.getUserEmail())
          .thenAnswer((_) async => 'test@test.com');

      // Act
      await authViewModel.checkAuthStatus();

      // Assert
      expect(authViewModel.state, AuthState.authenticated);
      expect(authViewModel.user, isNotNull);
      verify(mockAuthRepository.isLoggedIn()).called(1);
      verify(mockAuthRepository.getUserEmail()).called(1);
    });

    test('checkAuthStatus when not logged in should be unauthenticated',
        () async {
      // Arrange
      when(mockAuthRepository.isLoggedIn()).thenAnswer((_) async => false);

      // Act
      await authViewModel.checkAuthStatus();

      // Assert
      expect(authViewModel.state, AuthState.unauthenticated);
      verify(mockAuthRepository.isLoggedIn()).called(1);
    });
  });
}
