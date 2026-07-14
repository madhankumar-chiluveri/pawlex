import '../models/parent_models.dart';

abstract class ParentState {}

class ParentLoading extends ParentState {}

class ParentError extends ParentState {
  final String message;
  ParentError(this.message);
}

class ParentLoaded extends ParentState {
  final String selectedFilter;
  final List<ParentVisit> allVisits;
  final List<Pet> pets;

  ParentLoaded({
    required this.selectedFilter,
    required this.allVisits,
    required this.pets,
  });
}

