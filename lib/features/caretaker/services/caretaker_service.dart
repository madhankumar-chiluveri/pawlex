import 'package:dio/dio.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_init.dart';
import '../models/caretaker_models.dart';

class CaretakerService {
  final Dio _dio;

  CaretakerService({Dio? dio}) : _dio = dio ?? getIt<Dio>();

  Future<List<CaretakerJob>> fetchSchedule() async {
    final response = await _dio.get(AppConstants.caretakerScheduleEndpoint);
    final List<dynamic> data = response.data;
    return data.map((json) {
      return CaretakerJob(
        time: json['time'] ?? '',
        period: json['period'] ?? '',
        petName: json['who'] ?? '',
        details: json['sub'] ?? '',
        status: json['s'] ?? '',
        pay: json['pay'] ?? '',
        imageUrl: json['url'] ?? '',
      );
    }).toList();
  }

  Future<List<ChecklistTask>> fetchChecklist() async {
    final response = await _dio.get(AppConstants.caretakerChecklistEndpoint);
    final List<dynamic> data = response.data;
    return data.map((json) {
      return ChecklistTask(
        title: json['t'] ?? '',
        isDone: json['done'] ?? false,
      );
    }).toList();
  }

  Future<void> claimJob(String petName, String taskType) async {
    await _dio.post(
      AppConstants.caretakerClaimJobEndpoint,
      data: {
        'petName': petName,
        'taskType': taskType,
      },
    );
  }
}

