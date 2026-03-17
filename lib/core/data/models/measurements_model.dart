class MeasurementModel {
  final double length;
  final double shoulder;
  final double chest;
  final double waist;
  final double neck;
  final double sleeve;
  final double width;
  final double elZeel;
  final String notes;

  MeasurementModel({
    required this.length,
    required this.shoulder,
    required this.chest,
    required this.waist,
    required this.neck,
    required this.sleeve,
    required this.width,
    required this.elZeel,
    required this.notes,
  });

  factory MeasurementModel.fromMap(Map<String, dynamic> map) {
    return MeasurementModel(
      length: (map['length'] ?? 0).toDouble(),
      shoulder: (map['shoulder'] ?? 0).toDouble(),
      chest: (map['chest'] ?? 0).toDouble(),
      waist: (map['waist'] ?? 0).toDouble(),
      neck: (map['neck'] ?? 0).toDouble(),
      sleeve: (map['sleeve'] ?? 0).toDouble(),
      width: (map['width'] ?? 0).toDouble(),
      elZeel: (map['elZeel'] ?? 0).toDouble(),
      notes: map['notes'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'length': length,
      'shoulder': shoulder,
      'chest': chest,
      'waist': waist,
      'neck': neck,
      'sleeve': sleeve,
      'width': width,
      'elZeel': elZeel,
      'notes': notes,
    };
  }
}
