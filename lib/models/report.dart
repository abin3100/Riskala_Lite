class Report {
  final String subject;
  final String description;
  final bool isAnonymous;

  Report({
    required this.subject,
    required this.description,
    this.isAnonymous = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'subject': subject,
      'description': description,
      'is_anonymous': isAnonymous,
    };
  }
}
