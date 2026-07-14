import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'app_constants.dart';
import '../network/mock_interceptor.dart';
import '../../../features/auth/services/auth_service.dart';
import '../../../features/parent/services/parent_service.dart';
import '../../../features/caretaker/services/caretaker_service.dart';
import '../../../features/admin/services/admin_service.dart';

final getIt = GetIt.instance;

class AppInit {
  static Future<void> init() async {
    // 1. Initialize SharedPreferences
    final sharedPrefs = await SharedPreferences.getInstance();
    getIt.registerLazySingleton<SharedPreferences>(() => sharedPrefs);

    // 2. Configure Dio HTTP Client
    getIt.registerLazySingleton<Dio>(() {
      final dio = Dio(
        BaseOptions(
          baseUrl: AppConstants.baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        ),
      );
      // Attach our Custom Mock Interceptor to handle endpoints offline
      dio.interceptors.add(MockInterceptor());
      return dio;
    });

    // 3. Register Feature Services as Lazy Singletons
    getIt.registerLazySingleton<AuthService>(() => AuthService());
    getIt.registerLazySingleton<ParentService>(() => ParentService());
    getIt.registerLazySingleton<CaretakerService>(() => CaretakerService());
    getIt.registerLazySingleton<AdminService>(() => AdminService());
  }
}
