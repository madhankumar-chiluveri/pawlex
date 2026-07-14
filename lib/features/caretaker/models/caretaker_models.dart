class CaretakerJob {
  final String time;
  final String period;
  final String petName;
  final String details;
  final String status;
  final String pay;
  final String imageUrl;

  CaretakerJob({
    required this.time,
    required this.period,
    required this.petName,
    required this.details,
    required this.status,
    required this.pay,
    required this.imageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'time': time,
      'period': period,
      'who': petName,
      'sub': details,
      's': status,
      'pay': pay,
      'url': imageUrl,
    };
  }
}

class ChecklistTask {
  final String title;
  final bool isDone;

  ChecklistTask({
    required this.title,
    required this.isDone,
  });

  ChecklistTask copyWith({bool? isDone}) {
    return ChecklistTask(
      title: title,
      isDone: isDone ?? this.isDone,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      't': title,
      'done': isDone,
    };
  }
}
