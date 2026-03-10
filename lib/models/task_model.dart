class Task {
  String? id;
  String? title;
  String? status;
  int? priority;
  String? priorityColorHex;
  DateTime? timestamp;
  String? description;
  String? userId;

  Task({
    this.id,
    this.title,
    this.status,
    this.priority,
    this.priorityColorHex,
    this.timestamp,
    this.description,
    this.userId,
  });

  factory Task.fromJson(Map<String, dynamic> json) => Task(
        id: json["id"],
        title: json["title"],
        status: json["status"],
        priority: json["priority"],
        priorityColorHex: json["priority_color_hex"],
        timestamp: json["timestamp"] == null ? null : DateTime.tryParse(json["timestamp"]),
        description: json["description"],
        userId: json["userId"],
      );

  factory Task.fromFirestore(Map<String, dynamic> json, String documentId) => Task(
        id: documentId,
        title: json["title"],
        status: json["status"],
        priority: json["priority"],
        priorityColorHex: json["priority_color_hex"],
        timestamp: json["timestamp"] == null ? null : DateTime.tryParse(json["timestamp"]),
        description: json["description"],
        userId: json["userId"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "status": status,
        "priority": priority,
        "priority_color_hex": priorityColorHex,
        "timestamp": timestamp?.toIso8601String(),
        "description": description,
        "userId": userId,
      };
}
