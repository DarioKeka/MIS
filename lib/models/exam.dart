class Exam {
  final String subjectName;
  final DateTime dateTime;
  final List<String> classrooms;

  const Exam({
    required this.subjectName,
    required this.dateTime,
    required this.classrooms,
  });

  bool get isPast => dateTime.isBefore(DateTime.now());

  String remainingTimeText({DateTime? referenceTime}) {
    final now = referenceTime ?? DateTime.now();
    final difference = dateTime.difference(now);

    if (difference.isNegative || difference.inMinutes == 0) {
      return 'Испитот е веќе поминат';
    }

    final days = difference.inDays;
    final hours = difference.inHours.remainder(24);
    return '$days дена, $hours часа';
  }
}