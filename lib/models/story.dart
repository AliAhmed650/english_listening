enum StoryLevel { beginner, intermediate, advanced }

extension StoryLevelLabel on StoryLevel {
  String get labelAr {
    switch (this) {
      case StoryLevel.beginner:
        return 'مبتدئ';
      case StoryLevel.intermediate:
        return 'متوسط';
      case StoryLevel.advanced:
        return 'متقدم';
    }
  }
}

class Story {
  final String id;
  final String title;
  final String category;
  final StoryLevel level;
  final String text;

  const Story({
    required this.id,
    required this.title,
    required this.category,
    required this.level,
    required this.text,
  });

  int get wordCount => text.split(RegExp(r'\s+')).length;
}
