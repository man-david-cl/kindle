class ProjectModel {
  String id;
  String title;
  String rawContent;
  String cleanedContent;
  String paraphrasedContent;
  String formattedContent;
  bool isFormattingComplete;
  DateTime createdAt;

  ProjectModel({
    required this.id,
    required this.title,
    required this.rawContent,
    this.cleanedContent = '',
    this.paraphrasedContent = '',
    this.formattedContent = '',
    this.isFormattingComplete = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
}
