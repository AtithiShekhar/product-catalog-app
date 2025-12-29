import 'package:product_catalog_app/core/constants/app_constants.dart';
import 'package:product_catalog_app/data/models/user.dart';
import 'package:product_catalog_app/services/storage_service.dart';

class AuthRepository {
  final StorageService _storageService;

  AuthRepository(this._storageService);

  Future<User> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Mock authentication
    if (email == AppConstants.mockEmail && password == AppConstants.mockPassword) {
      final user = User(
        email: email,
        token: 'mock_token_${DateTime.now().millisecondsSinceEpoch}',
      );

      // Save to local storage
      await _storageService.saveBool(AppConstants.keyIsLoggedIn, true);
      await _storageService.saveString(AppConstants.keyUserEmail, email);
      await _storageService.saveString(AppConstants.keyAuthToken, user.token);

      return user;
    } else {
      throw Exception(AppStrings.invalidCredentials);
    }
  }

  Future<void> logout() async {
    await _storageService.remove(AppConstants.keyIsLoggedIn);
    await _storageService.remove(AppConstants.keyUserEmail);
    await _storageService.remove(AppConstants.keyAuthToken);
  }

  Future<bool> isLoggedIn() async {
    return await _storageService.getBool(AppConstants.keyIsLoggedIn) ?? false;
  }

  Future<String?> getUserEmail() async {
    return await _storageService.getString(AppConstants.keyUserEmail);
  }
}
