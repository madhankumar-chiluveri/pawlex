import 'dart:async';
import 'package:dio/dio.dart';
import '../data/mock_db.dart';
import '../constants/app_constants.dart';
import '../../features/parent/models/parent_models.dart';
import '../../features/caretaker/models/caretaker_models.dart';


class MockInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // 1. Log request details
    final fullUrl = '${options.baseUrl}${options.path}';
    print('[MockAPI Request] => $options.method $fullUrl');
    if (options.data != null) {
      print('[MockAPI Request Data] => ${options.data}');
    }

    // 2. Simulate network latency
    final ms = 900 + (MockDb.simulateErrors || MockDb.simulateEmptyStates ? 300 : 600); // 900ms - 1500ms
    await Future.delayed(Duration(milliseconds: ms));

    // 3. Simulate Server Errors (500 Internal Server Error)
    if (MockDb.simulateErrors && !options.path.contains('/auth/')) {
      print('[MockAPI Response] => SIMULATED FAILURE (500)');
      handler.reject(
        DioException(
          requestOptions: options,
          response: Response(
            requestOptions: options,
            statusCode: 500,
            statusMessage: 'Internal Server Error (Simulated Sandbox)',
          ),
          type: DioExceptionType.badResponse,
          message: 'Failed to connect to servers. (Simulated Sandbox Exception)',
        ),
      );
      return;
    }

    // 4. Handle Mock Endpoint Routing
    final path = options.path;
    dynamic responseData;

    try {
      if (path == AppConstants.sendOtpEndpoint) {
        final phone = options.data?['phone'] ?? '';
        if (phone.toString().length < 10) {
          handler.reject(
            DioException(
              requestOptions: options,
              response: Response(
                requestOptions: options,
                statusCode: 400,
                statusMessage: 'Invalid mobile number format.',
              ),
              type: DioExceptionType.badResponse,
            ),
          );
          return;
        }
        responseData = {'success': true, 'message': 'OTP sent to $phone.'};
      } 
      
      else if (path == AppConstants.verifyOtpEndpoint) {
        responseData = {'success': true, 'token': 'mock_token_xyz123'};
      } 
      
      else if (path == AppConstants.registerEndpoint) {
        final name = options.data?['name'] ?? '';
        final email = options.data?['email'] ?? '';
        final phone = options.data?['phone'] ?? '';
        final roleStr = options.data?['role'] ?? 'parent';
        
        responseData = {
          'success': true,
          'user': {
            'name': name,
            'email': email,
            'phone': phone,
            'role': roleStr,
          }
        };
      } 
      
      else if (path == AppConstants.logoutEndpoint) {
        responseData = {'success': true};
      } 
      
      else if (path == AppConstants.parentHistoryEndpoint) {
        if (MockDb.simulateEmptyStates) {
          responseData = <dynamic>[];
        } else {
          responseData = MockDb.visitsHistory.map((v) => v.toMap()).toList();
        }
      } 
      
      else if (path == AppConstants.caretakerScheduleEndpoint) {
        if (MockDb.simulateEmptyStates) {
          responseData = <dynamic>[];
        } else {
          responseData = MockDb.caretakerSchedule.map((j) => j.toMap()).toList();
        }
      } 
      
      else if (path == AppConstants.caretakerChecklistEndpoint) {
        responseData = MockDb.activeChecklist.map((t) => t.toMap()).toList();
      } 
      
      else if (path == AppConstants.adminClientsEndpoint) {
        if (MockDb.simulateEmptyStates) {
          responseData = <dynamic>[];
        } else {
          responseData = MockDb.adminClients.map((c) => c.toMap()).toList();
        }
      } 
      
      else if (path == AppConstants.adminCaretakersEndpoint) {
        responseData = MockDb.adminCaretakers.map((c) => c.toMap()).toList();
      } 
      
      else if (path == AppConstants.parentAddPetEndpoint) {
        final name = options.data?['name'] ?? '';
        final breed = options.data?['breed'] ?? '';
        final type = options.data?['type'] ?? '';
        final imageUrl = options.data?['imageUrl'] ?? 'https://images.unsplash.com/photo-1543466835-00a7907e9de1?auto=format&fit=crop&q=80&w=200';
        final newPet = Pet(
          name: name,
          breed: breed,
          type: type,
          imageUrl: imageUrl,
          microchipId: options.data?['microchipId'] ?? 'Not recorded',
          vaccineStatus: options.data?['vaccineStatus'] ?? 'Not recorded',
          diet: options.data?['diet'] ?? 'Standard feeding routine',
          behaviorNotes: options.data?['behaviorNotes'] ?? 'No special handling notes',
          vetName: options.data?['vetName'] ?? 'Not assigned',
          vetPhone: options.data?['vetPhone'] ?? 'Not recorded',
          emergencyNotes: options.data?['emergencyNotes'] ?? 'Contact parent before any non-routine care.',
        );
        MockDb.pets.add(newPet);
        responseData = {'success': true};
      }
      
      else if (path == AppConstants.parentBookVisitEndpoint) {
        final date = options.data?['date'] ?? 'Jun 10';
        final caretakerName = options.data?['caretakerName'] ?? '—';
        final taskType = options.data?['taskType'] ?? 'Walk · 30 min';
        final petName = options.data?['petName'] ?? 'Bella';
        final price = options.data?['price'] ?? '\$36';
        final avatarKind = options.data?['avatarKind'] ?? 'default';
        final newVisit = ParentVisit(
          date: date,
          caretakerName: caretakerName,
          taskType: taskType,
          petName: petName,
          price: price,
          rating: 0,
          status: caretakerName == '—' ? 'requested' : 'assigned',
          avatarKind: avatarKind,
        );
        MockDb.visitsHistory.insert(0, newVisit);
        
        if (caretakerName != '—') {
          MockDb.caretakerSchedule.add(
            CaretakerJob(
              time: '4:00',
              period: 'PM',
              petName: petName,
              details: 'Maya R. · $taskType',
              status: 'assigned',
              pay: price,
              imageUrl: 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&q=80&w=100',
            ),
          );
        }
        responseData = {'success': true};
      }
      
      else if (path == AppConstants.caretakerClaimJobEndpoint) {
        final petName = options.data?['petName'] ?? '';
        
        int idx = MockDb.visitsHistory.indexWhere((v) => v.petName == petName && v.status == 'requested');
        if (idx != -1) {
          final old = MockDb.visitsHistory[idx];
          MockDb.visitsHistory[idx] = ParentVisit(
            date: old.date,
            caretakerName: 'Jordan P.',
            taskType: old.taskType,
            petName: old.petName,
            price: old.price,
            rating: old.rating,
            status: 'assigned',
            avatarKind: 'default',
          );
          
          MockDb.caretakerSchedule.add(
            CaretakerJob(
              time: '4:00',
              period: 'PM',
              petName: old.petName,
              details: 'Maya R. · ${old.taskType}',
              status: 'assigned',
              pay: old.price,
              imageUrl: 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&q=80&w=100',
            ),
          );
          responseData = {'success': true};
        } else {
          responseData = {'success': false, 'message': 'Job not found or already assigned.'};
        }
      }
      
      else if (path == AppConstants.adminAddVisitEndpoint) {
        final petName = options.data?['petName'] ?? 'Bella';
        final taskType = options.data?['taskType'] ?? 'Walk · 30 min';
        final price = options.data?['price'] ?? '\$36';
        final newVisit = ParentVisit(
          date: 'Today',
          caretakerName: '—',
          taskType: taskType,
          petName: petName,
          price: price,
          rating: 0,
          status: 'requested',
          avatarKind: 'default',
        );
        MockDb.visitsHistory.insert(0, newVisit);
        responseData = {'success': true};
      }
      
      else if (path == AppConstants.adminAssignCaretakerEndpoint) {
        final petName = options.data?['petName'] ?? '';
        final caretakerName = options.data?['caretakerName'] ?? 'Jordan P.';
        final duration = options.data?['duration'] ?? 30;
        final price = options.data?['price'] ?? '\$36';
        
        int idx = MockDb.visitsHistory.indexWhere((v) => v.petName == petName && v.status == 'requested');
        if (idx != -1) {
          final old = MockDb.visitsHistory[idx];
          MockDb.visitsHistory[idx] = ParentVisit(
            date: old.date,
            caretakerName: caretakerName,
            taskType: '${old.taskType.split(' · ')[0]} · $duration min',
            petName: old.petName,
            price: price,
            rating: old.rating,
            status: 'assigned',
            avatarKind: caretakerName == 'Priya N.' ? 'gold' : 'default',
          );
          
          MockDb.caretakerSchedule.add(
            CaretakerJob(
              time: '4:00',
              period: 'PM',
              petName: old.petName,
              details: 'Maya R. · ${old.taskType.split(' · ')[0]} $duration min',
              status: 'assigned',
              pay: price,
              imageUrl: caretakerName == 'Priya N.'
                  ? 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&q=80&w=100'
                  : 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&q=80&w=100',
            ),
          );
          responseData = {'success': true};
        } else {
          responseData = {'success': false, 'message': 'Request not found.'};
        }
      }
      
      else
 {
        // Unhandled mock route
        handler.next(options);
        return;
      }

      print('[MockAPI Response] => 200 OK (Simulated SUCCESS)');
      handler.resolve(
        Response(
          requestOptions: options,
          data: responseData,
          statusCode: 200,
          statusMessage: 'OK',
        ),
      );
    } catch (e) {
      handler.reject(
        DioException(
          requestOptions: options,
          message: e.toString(),
          type: DioExceptionType.unknown,
        ),
      );
    }
  }
}
