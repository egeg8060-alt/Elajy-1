class Medicine {
  final int? id;
  final String name;
  final String activeIngredient;
  final String dosage;
  final String time;
  final String sideEffects;
  final String contraindications;
  final int frequency; // عدد المرات في اليوم
  final int duration; // مدة الكورس بالأيام

  Medicine({
    this.id,
    required this.name,
    required this.activeIngredient,
    required this.dosage,
    required this.time,
    required this.sideEffects,
    required this.contraindications,
    required this.frequency,
    required this.duration,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'activeIngredient': activeIngredient,
      'dosage': dosage,
      'time': time,
      'sideEffects': sideEffects,
      'contraindications': contraindications,
      'frequency': frequency,
      'duration': duration,
    };
  }

  factory Medicine.fromMap(Map<String, dynamic> map) {
    return Medicine(
      id: map['id'],
      name: map['name'],
      activeIngredient: map['activeIngredient'],
      dosage: map['dosage'],
      time: map['time'],
      sideEffects: map['sideEffects'],
      contraindications: map['contraindications'],
      frequency: map['frequency'],
      duration: map['duration'],
    );
  }
}
