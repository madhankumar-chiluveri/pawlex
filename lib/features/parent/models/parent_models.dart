class Pet {
  final String name;
  final String breed;
  final String type;
  final String imageUrl;
  final String microchipId;
  final String vaccineStatus;
  final String diet;
  final String behaviorNotes;
  final String vetName;
  final String vetPhone;
  final String emergencyNotes;

  Pet({
    required this.name,
    required this.breed,
    required this.type,
    required this.imageUrl,
    this.microchipId = 'Not recorded',
    this.vaccineStatus = 'Not recorded',
    this.diet = 'Standard feeding routine',
    this.behaviorNotes = 'No special handling notes',
    this.vetName = 'Not assigned',
    this.vetPhone = 'Not recorded',
    this.emergencyNotes = 'Contact parent before any non-routine care.',
  });

  Pet copyWith({
    String? name,
    String? breed,
    String? type,
    String? imageUrl,
    String? microchipId,
    String? vaccineStatus,
    String? diet,
    String? behaviorNotes,
    String? vetName,
    String? vetPhone,
    String? emergencyNotes,
  }) {
    return Pet(
      name: name ?? this.name,
      breed: breed ?? this.breed,
      type: type ?? this.type,
      imageUrl: imageUrl ?? this.imageUrl,
      microchipId: microchipId ?? this.microchipId,
      vaccineStatus: vaccineStatus ?? this.vaccineStatus,
      diet: diet ?? this.diet,
      behaviorNotes: behaviorNotes ?? this.behaviorNotes,
      vetName: vetName ?? this.vetName,
      vetPhone: vetPhone ?? this.vetPhone,
      emergencyNotes: emergencyNotes ?? this.emergencyNotes,
    );
  }
}

class ParentVisit {
  final String date;
  final String caretakerName;
  final String taskType;
  final String petName;
  final String price;
  final int rating;
  final String status;
  final String avatarKind;

  ParentVisit({
    required this.date,
    required this.caretakerName,
    required this.taskType,
    required this.petName,
    required this.price,
    required this.rating,
    required this.status,
    required this.avatarKind,
  });

  Map<String, dynamic> toMap() {
    return {
      'd': date,
      'who': caretakerName,
      'task': taskType,
      'pet': petName,
      'price': price,
      'r': rating,
      's': status,
      'kind': avatarKind,
    };
  }
}
