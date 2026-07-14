import '../models/parent_models.dart';

abstract class ParentEvent {}

class LoadParentHistory extends ParentEvent {}

class ParentFilterHistory extends ParentEvent {
  final String petName;
  ParentFilterHistory(this.petName);
}

class AddParentPet extends ParentEvent {
  final Pet pet;
  AddParentPet(this.pet);
}

class BookParentVisit extends ParentEvent {
  final ParentVisit visit;
  BookParentVisit(this.visit);
}

