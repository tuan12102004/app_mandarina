class StudentEntity {
  final int id;
  final String? name;
  final bool? isPresent;

  const StudentEntity({
    required this.id,
    required this.name,
    this.isPresent = false,
  });
  StudentEntity copyWith({
    int? id,
    String? name,
    bool? isPresent,
  }) {
    return StudentEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      isPresent: isPresent ?? this.isPresent,
    );
  }
}
