import 'package:dio/dio.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_init.dart';
import '../models/parent_models.dart';
import '../../../core/data/mock_db.dart';


class ParentService {
  final Dio _dio;

  ParentService({Dio? dio}) : _dio = dio ?? getIt<Dio>();

  Future<List<ParentVisit>> fetchHistory() async {
    final response = await _dio.get(AppConstants.parentHistoryEndpoint);
    final List<dynamic> data = response.data;
    return data.map((json) {
      return ParentVisit(
        date: json['d'] ?? '',
        caretakerName: json['who'] ?? '',
        taskType: json['task'] ?? '',
        petName: json['pet'] ?? '',
        price: json['price'] ?? '',
        rating: json['r'] ?? 0,
        status: json['s'] ?? '',
        avatarKind: json['kind'] ?? '',
      );
    }).toList();
  }

  Future<List<Pet>> fetchPets() async {
    // We can simulate fetching pets from the interceptor or direct. Let's make an API call to a virtual endpoint.
    // In our MockInterceptor, we handled /parent/add-pet. Let's add a GET endpoint or fetch from MockDb.
    // To make it simple, we can fetch from static MockDb directly or do a GET to a mock endpoint.
    // Since MockDb.pets is already loaded locally and interceptor supports mutations, let's fetch using Dio if we want to simulate full network cycle,
    // or just return from MockDb. Let's use MockDb directly for local quick access or write an endpoint.
    // Let's call /parent/pets. But wait, did we handle it in MockInterceptor? No, but MockInterceptor handles parentAddPetEndpoint.
    // Let's just return MockDb.pets directly to bypass unnecessary overhead, or let's use MockDb.pets since it's an in-memory db.
    // Wait, let's query MockDb.pets directly for simplicity and robustness.
    await Future.delayed(const Duration(milliseconds: 600));
    return List.from(MockDb.pets);
  }

  Future<void> addPet(Pet pet) async {
    await _dio.post(
      AppConstants.parentAddPetEndpoint,
      data: {
        'name': pet.name,
        'breed': pet.breed,
        'type': pet.type,
        'imageUrl': pet.imageUrl,
        'microchipId': pet.microchipId,
        'vaccineStatus': pet.vaccineStatus,
        'diet': pet.diet,
        'behaviorNotes': pet.behaviorNotes,
        'vetName': pet.vetName,
        'vetPhone': pet.vetPhone,
        'emergencyNotes': pet.emergencyNotes,
      },
    );
  }

  Future<void> bookVisit(ParentVisit visit) async {
    await _dio.post(
      AppConstants.parentBookVisitEndpoint,
      data: {
        'date': visit.date,
        'caretakerName': visit.caretakerName,
        'taskType': visit.taskType,
        'petName': visit.petName,
        'price': visit.price,
        'avatarKind': visit.avatarKind,
      },
    );
  }
}
