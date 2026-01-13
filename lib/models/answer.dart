/// Model class representing an answer from the book
class Answer {
  final String id;
  final String text;
  final String? category;
  final DateTime? timestamp;

  Answer({
    required this.id,
    required this.text,
    this.category,
    this.timestamp,
  });

  /// Convert Answer to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'category': category,
      'timestamp': timestamp?.toIso8601String(),
    };
  }

  /// Create Answer from JSON
  factory Answer.fromJson(Map<String, dynamic> json) {
    return Answer(
      id: json['id'] as String,
      text: json['text'] as String,
      category: json['category'] as String?,
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'] as String)
          : null,
    );
  }

  /// Create a copy of Answer with updated fields
  Answer copyWith({
    String? id,
    String? text,
    String? category,
    DateTime? timestamp,
  }) {
    return Answer(
      id: id ?? this.id,
      text: text ?? this.text,
      category: category ?? this.category,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}

