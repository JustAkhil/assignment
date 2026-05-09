class StoryModel {
  String? by;
  int? id;
  List<dynamic>? kids;
  int? parent;
  String? text;
  int? time;
  String? type;
  String? title;
  int? score;
  String? url;
  StoryModel({
    this.by,
    this.id,
    this.kids,
    this.parent,
    this.text,
    this.time,
    this.type,
    this.title,
    this.score,
    this.url,
});

  factory StoryModel.fromJson(Map<String, dynamic> json) {
    return StoryModel(
      by: json['by'],
      id: json['id'],
      kids: json['kids'],
      parent: json['parent'],
      text: json['text'],
      time: json['time'],
      type: json['type'],
      title: json['title'],
      score: json['score'],
      url: json['url'],
    );
  }
}