import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_init.dart';
import '../models/user_model.dart';

class AuthService {
  final Dio _dio;
  
  AuthService({Dio? dio}) : _dio = dio ?? getIt<Dio>();

  Future<bool> sendOtp(String phone) async {
    final response = await _dio.post(
      AppConstants.sendOtpEndpoint,
      data: {'phone': phone},
    );
    final data = response.data;
    return data['success'] ?? false;
  }

  Future<bool> verifyOtp(String code) async {
    final response = await _dio.post(
      AppConstants.verifyOtpEndpoint,
      data: {'code': code},
    );
    final data = response.data;
    
    if (data['success'] == true) {
      // Store token in SharedPreferences
      final prefs = getIt<SharedPreferences>();
      await prefs.setString(AppConstants.keyAuthToken, data['token'] ?? 'mock_token');
      return true;
    }
    return false;
  }

  Future<UserProfile> registerUser({
    required String name,
    required String email,
    required String phone,
    required PawlexRole role,
  }) async {
    final response = await _dio.post(
      AppConstants.registerEndpoint,
      data: {
        'name': name,
        'email': email,
        'phone': phone,
        'role': role.name,
      },
    );
    final data = response.data;
    
    if (data['success'] == true) {
      final userMap = data['user'] as Map<String, dynamic>;
      final user = UserProfile.fromMap(userMap);
      
      // Store user details in SharedPreferences
      final prefs = getIt<SharedPreferences>();
      await prefs.setString(AppConstants.keyUserProfile, jsonEncode(user.toMap()));
      return user;
    } else {
      throw Exception('Registration failed on server.');
    }
  }

  Future<UserProfile?> getStoredUser() async {
    final prefs = getIt<SharedPreferences>();
    final jsonStr = prefs.getString(AppConstants.keyUserProfile);
    if (jsonStr == null || jsonStr.isEmpty) return null;
    try {
      final Map<String, dynamic> data = jsonDecode(jsonStr) as Map<String, dynamic>;
      return UserProfile.fromMap(data);
    } catch (_) {
      return null;
    }
  }

  Future<void> logout() async {
    await _dio.post(AppConstants.logoutEndpoint);
    
    // Clear SharedPreferences session keys
    final prefs = getIt<SharedPreferences>();
    await prefs.remove(AppConstants.keyAuthToken);
    await prefs.remove(AppConstants.keyUserProfile);
  }
}
