abstract class AdminEvent {}

class AdminSelectCaretaker extends AdminEvent {
  final int index;
  AdminSelectCaretaker(this.index);
}

class AdminSetDuration extends AdminEvent {
  final int duration;
  AdminSetDuration(this.duration);
}

class AdminSearchClients extends AdminEvent {
  final String query;
  AdminSearchClients(this.query);
}

class AdminAddVisitEvent extends AdminEvent {
  final String petName;
  final String taskType;
  final String price;
  AdminAddVisitEvent(this.petName, this.taskType, this.price);
}

class AdminAssignCaretakerEvent extends AdminEvent {
  final String petName;
  final String caretakerName;
  final int duration;
  final String price;
  AdminAssignCaretakerEvent(this.petName, this.caretakerName, this.duration, this.price);
}

