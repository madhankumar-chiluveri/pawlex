import 'package:dio/dio.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_init.dart';
import '../models/admin_models.dart';

class AdminService {
  final Dio _dio;

  AdminService({Dio? dio}) : _dio = dio ?? getIt<Dio>();

  Future<List<ClientAccount>> fetchClients() async {
    final response = await _dio.get(AppConstants.adminClientsEndpoint);
    final List<dynamic> data = response.data;
    return data.map((json) {
      return ClientAccount(
        name: json['n'] ?? '',
        pets: json['pets'] ?? '',
        visits: json['visits'] ?? 0,
        plan: json['plan'] ?? '',
        label: json['label'] ?? '',
      );
    }).toList();
  }

  Future<List<CaretakerCandidate>> fetchCaretakersTeam() async {
    final response = await _dio.get(AppConstants.adminCaretakersEndpoint);
    final List<dynamic> data = response.data;
    return data.map((json) {
      return CaretakerCandidate(
        name: json['n'] ?? '',
        rating: (json['r'] as num?)?.toDouble() ?? 0.0,
        distance: json['dist'] ?? '',
        freeStatus: json['free'] ?? '',
        rate: json['rate'] ?? 0,
        isBusy: json['busy'] ?? false,
        avatarKind: json['kind'] ?? '',
      );
    }).toList();
  }

  Future<void> addVisit(String petName, String taskType, String price) async {
    await _dio.post(
      AppConstants.adminAddVisitEndpoint,
      data: {
        'petName': petName,
        'taskType': taskType,
        'price': price,
      },
    );
  }

  Future<void> assignCaretaker(String petName, String caretakerName, int duration, String price) async {
    await _dio.post(
      AppConstants.adminAssignCaretakerEndpoint,
      data: {
        'petName': petName,
        'caretakerName': caretakerName,
        'duration': duration,
        'price': price,
      },
    );
  }
}

