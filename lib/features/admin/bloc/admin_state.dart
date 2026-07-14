class AdminState {
  final int selectedCaretakerIndex;
  final int durationMinutes;
  final String searchQuery;

  AdminState({
    required this.selectedCaretakerIndex,
    required this.durationMinutes,
    required this.searchQuery,
  });

  AdminState copyWith({
    int? selectedCaretakerIndex,
    int? durationMinutes,
    String? searchQuery,
  }) {
    return AdminState(
      selectedCaretakerIndex: selectedCaretakerIndex ?? this.selectedCaretakerIndex,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}
