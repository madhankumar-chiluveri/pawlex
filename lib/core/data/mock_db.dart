import 'dart:async';
import 'dart:math';
import '../../features/parent/models/parent_models.dart';
import '../../features/caretaker/models/caretaker_models.dart';
import '../../features/admin/models/admin_models.dart';

class MockDb {
  static final _random = Random();
  static bool simulateErrors = false;
  static bool simulateEmptyStates = false;

  static final List<Map<String, dynamic>> notifications = [
    {
      'title': 'Caretaker Checked In',
      'body': 'Jordan P. has started the walk with Bella.',
      'type': 'success',
      'time': '5m ago',
      'read': false,
    },
    {
      'title': 'Job Request Posted',
      'body': 'A new open walk request has been posted for Milo.',
      'type': 'info',
      'time': '1h ago',
      'read': false,
    },
    {
      'title': 'Vaccination Alert',
      'body': 'Milo\'s annual DAPP booster is due in 12 days.',
      'type': 'warning',
      'time': '1d ago',
      'read': true,
    },
  ];

  // Global Mock Database Cache
  static final List<Pet> pets = [

    Pet(
      name: 'Bella',
      breed: 'Golden Retriever',
      type: 'Dog',
      imageUrl: 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&q=80&w=200',
      microchipId: '985-141-772-308-441',
      vaccineStatus: 'Rabies and DAPP current through Apr 2027',
      diet: '1.5 cups grain-free kibble twice daily. No poultry treats.',
      behaviorNotes: 'Friendly with people, pulls near cyclists, anxious around scooters.',
      vetName: 'Downtown Veterinary Group',
      vetPhone: '(555) 019-8841',
      emergencyNotes: 'Use front-clip harness. Call Maya before off-leash areas or medication.',
    ),
    Pet(
      name: 'Milo',
      breed: 'Tabby cat · 2y',
      type: 'Cat',
      imageUrl: 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&q=80&w=200',
      microchipId: '985-124-660-019-203',
      vaccineStatus: 'FVRCP booster due in 12 days',
      diet: 'Half can wet food at noon, dry food free-feed. Sensitive stomach.',
      behaviorNotes: 'Calm but hides from new sitters. Prefers slow introductions and quiet rooms.',
      vetName: 'Pine Street Cat Clinic',
      vetPhone: '(555) 018-3320',
      emergencyNotes: 'Do not lift if hiding. Leave carrier open in the laundry room.',
    ),
  ];

  static final List<ParentVisit> visitsHistory = [
    ParentVisit(
      date: 'Jun 2',
      caretakerName: 'Jordan P.',
      taskType: 'Walk · 30 min',
      petName: 'Bella',
      price: '\$36',
      rating: 5,
      status: 'completed',
      avatarKind: 'default',
    ),
    ParentVisit(
      date: 'May 31',
      caretakerName: 'Priya N.',
      taskType: 'Daycare · 6 hr',
      petName: 'Milo',
      price: '\$78',
      rating: 5,
      status: 'completed',
      avatarKind: 'gold',
    ),
    ParentVisit(
      date: 'May 28',
      caretakerName: 'Jordan P.',
      taskType: 'Walk · 45 min',
      petName: 'Bella',
      price: '\$48',
      rating: 4,
      status: 'completed',
      avatarKind: 'default',
    ),
    ParentVisit(
      date: 'May 24',
      caretakerName: 'Sam K.',
      taskType: 'Sitting · 2 hr',
      petName: 'Bella',
      price: '\$60',
      rating: 5,
      status: 'completed',
      avatarKind: 'default',
    ),
    ParentVisit(
      date: 'May 20',
      caretakerName: 'Priya N.',
      taskType: 'Walk · 30 min',
      petName: 'Milo',
      price: '\$36',
      rating: 0,
      status: 'cancelled',
      avatarKind: 'gold',
    ),
  ];

  static final List<CaretakerJob> caretakerSchedule = [
    CaretakerJob(
      time: '9:15',
      period: 'AM',
      petName: 'Bella',
      details: 'Maya R. · Walk 30m',
      status: 'progress',
      pay: '\$36',
      imageUrl: 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&q=80&w=100',
    ),
    CaretakerJob(
      time: '11:30',
      period: 'AM',
      petName: 'Milo',
      details: 'Maya R. · Daycare drop',
      status: 'assigned',
      pay: '\$78',
      imageUrl: 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&q=80&w=100',
    ),
    CaretakerJob(
      time: '2:00',
      period: 'PM',
      petName: 'Cooper',
      details: 'Dan L. · Walk 45m',
      status: 'assigned',
      pay: '\$48',
      imageUrl: 'https://images.unsplash.com/photo-1543466835-00a7907e9de1?auto=format&fit=crop&q=80&w=100',
    ),
    CaretakerJob(
      time: '4:30',
      period: 'PM',
      petName: 'Luna',
      details: 'Eve T. · Sitting 2h',
      status: 'assigned',
      pay: '\$60',
      imageUrl: 'https://images.unsplash.com/photo-1583511655857-d19b40a7a54e?auto=format&fit=crop&q=80&w=100',
    ),
  ];

  static final List<ChecklistTask> activeChecklist = [
    ChecklistTask(title: 'Confirm pick-up', isDone: true),
    ChecklistTask(title: 'Start walk', isDone: true),
    ChecklistTask(title: 'Fresh water', isDone: true),
    ChecklistTask(title: 'Photo for Maya', isDone: false),
    ChecklistTask(title: 'Drop-off & treat', isDone: false),
  ];

  static final List<CaretakerCandidate> adminCaretakers = [
    CaretakerCandidate(
      name: 'Jordan P.',
      rating: 4.9,
      distance: '0.8 mi',
      freeStatus: 'Free now',
      rate: 24,
      isBusy: false,
      avatarKind: 'default',
    ),
    CaretakerCandidate(
      name: 'Priya N.',
      rating: 4.8,
      distance: '1.2 mi',
      freeStatus: 'Free at 11:00',
      rate: 22,
      isBusy: false,
      avatarKind: 'gold',
    ),
    CaretakerCandidate(
      name: 'Sam K.',
      rating: 4.7,
      distance: '2.0 mi',
      freeStatus: 'On a visit',
      rate: 20,
      isBusy: true,
      avatarKind: 'default',
    ),
  ];

  static final List<ClientAccount> adminClients = [
    ClientAccount(
      name: 'Maya R.',
      pets: 'Bella, Milo',
      visits: 18,
      plan: 'Premium',
      label: 'M',
    ),
    ClientAccount(
      name: 'Dan L.',
      pets: 'Coco',
      visits: 6,
      plan: '',
      label: 'D',
    ),
    ClientAccount(
      name: 'Eve T.',
      pets: 'Luna, Rex',
      visits: 24,
      plan: 'Premium',
      label: 'E',
    ),
    ClientAccount(
      name: 'Marco S.',
      pets: 'Pepper',
      visits: 3,
      plan: '',
      label: 'M',
    ),
  ];

  // Helper method to simulate loading network request
  static Future<void> _simulateLatency() async {
    final ms = _random.nextInt(600) + 900; // 900ms - 1500ms dynamic latency
    await Future.delayed(Duration(milliseconds: ms));
  }

  // --- API SIMULATORS ---

  static Future<List<ParentVisit>> fetchParentHistory() async {
    await _simulateLatency();
    if (simulateErrors) {
      throw Exception('Failed to connect to petcare servers. Please retry.');
    }
    if (simulateEmptyStates) {
      return [];
    }
    return List.from(visitsHistory);
  }

  static Future<List<CaretakerJob>> fetchCaretakerSchedule() async {
    await _simulateLatency();
    if (simulateErrors) {
      throw Exception('Internal Server Error (500). Please pull to refresh.');
    }
    if (simulateEmptyStates) {
      return [];
    }
    return List.from(caretakerSchedule);
  }

  static Future<List<ChecklistTask>> fetchActiveChecklist() async {
    await _simulateLatency();
    return List.from(activeChecklist);
  }

  static Future<List<CaretakerCandidate>> fetchAdminCaretakers() async {
    await _simulateLatency();
    return List.from(adminCaretakers);
  }

  static Future<List<ClientAccount>> fetchAdminClients() async {
    await _simulateLatency();
    if (simulateErrors) {
      throw Exception('Roster client sync failed. Connection lost.');
    }
    if (simulateEmptyStates) {
      return [];
    }
    return List.from(adminClients);
  }
}
