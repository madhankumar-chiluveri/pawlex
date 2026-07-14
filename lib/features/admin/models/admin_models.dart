class CaretakerCandidate {
  final String name;
  final double rating;
  final String distance;
  final String freeStatus;
  final int rate;
  final bool isBusy;
  final String avatarKind;

  CaretakerCandidate({
    required this.name,
    required this.rating,
    required this.distance,
    required this.freeStatus,
    required this.rate,
    required this.isBusy,
    required this.avatarKind,
  });

  Map<String, dynamic> toMap() {
    return {
      'n': name,
      'r': rating,
      'dist': distance,
      'free': freeStatus,
      'rate': rate,
      'busy': isBusy,
      'kind': avatarKind,
    };
  }
}

class ClientAccount {
  final String name;
  final String pets;
  final int visits;
  final String plan;
  final String label;

  ClientAccount({
    required this.name,
    required this.pets,
    required this.visits,
    required this.plan,
    required this.label,
  });

  Map<String, dynamic> toMap() {
    return {
      'n': name,
      'pets': pets,
      'visits': visits,
      'plan': plan,
      'label': label,
    };
  }
}
